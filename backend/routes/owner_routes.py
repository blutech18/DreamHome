# owner_routes.py
from flask import Blueprint, render_template, request, redirect, session, url_for, flash
from werkzeug.security import generate_password_hash, check_password_hash
import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from db import get_branch_connection, get_main_connection
from config import BRANCH_DBS

bp = Blueprint("owner", __name__, url_prefix="/owner")

def require_owner_login():
    """Check if property owner is logged in"""
    return "owner_id" in session and "owner_branch" in session

def get_owner_connection():
    """Get database connection for the logged-in owner's branch"""
    branch_key = session.get("owner_branch")
    if not branch_key:
        raise ValueError("No owner_branch in session")
    
    # If branch is "main", use main database connection
    if branch_key == "main":
        return get_main_connection(), branch_key
    else:
        return get_branch_connection(branch_key), branch_key

# ================= AUTHENTICATION =================

@bp.route("/register", methods=["GET", "POST"])
def register():
    # Get all active branches from database (including main)
    conn_main = get_main_connection()
    cur_main = conn_main.cursor(dictionary=True)
    try:
        cur_main.execute("SELECT branch_key, branch_name FROM Branch WHERE is_active=1 ORDER BY branch_key")
        all_branches = cur_main.fetchall()
    except:
        all_branches = []
    finally:
        cur_main.close()
        conn_main.close()
    
    # Show all branches from database (including main)
    # If no branches from DB, fallback to BRANCH_DBS + main
    if not all_branches:
        available_branches = [{'branch_key': key, 'branch_name': key.title()} for key in BRANCH_DBS.keys()]
        # Add main if not already in list
        if not any(b['branch_key'] == 'main' for b in available_branches):
            available_branches.insert(0, {'branch_key': 'main', 'branch_name': 'Main Office'})
    else:
        # Use all branches from database - no filtering
        available_branches = all_branches
    
    if request.method == "POST":
        first_name = request.form["first_name"]
        middle_name = request.form.get("middle_name", "")
        last_name = request.form["last_name"]
        email = request.form["email"]
        phone = request.form.get("contact_number", "")
        password = request.form["password"]
        branch_key = request.form.get("branch_key", "pueblo")  # Default to pueblo
        
        hashed = generate_password_hash(password)
        
        # Handle "main" branch - use main database if Property_Owner table exists there
        # Otherwise use a default branch database
        if branch_key == "main":
            # Try to use main database
            conn = get_main_connection()
            cur = conn.cursor(dictionary=True)
            try:
                # Check if Property_Owner table exists in main database
                cur.execute("SHOW TABLES LIKE 'Property_Owner'")
                table_exists = cur.fetchone()
                
                if table_exists:
                    # Check if email already exists
                    cur.execute("SELECT owner_id FROM Property_Owner WHERE email_address=%s", (email,))
                    existing = cur.fetchone()
                    if existing:
                        flash("Email already registered.", "error")
                        cur.close()
                        conn.close()
                        return render_template("owner_register.html", branches=available_branches)
                    
                    # Insert new owner in main database
                    cur.execute("""
                        INSERT INTO Property_Owner (
                            first_name, middle_name, last_name, email_address, 
                            contact_number, password_hash, date_registered, is_active
                        ) VALUES (%s, %s, %s, %s, %s, %s, NOW(), 1)
                    """, (first_name, middle_name, last_name, email, phone, hashed))
                    conn.commit()
                    cur.close()
                    conn.close()
                    flash("Registration successful! Please login.", "success")
                    return redirect(url_for("user.login"))
                else:
                    # Property_Owner table doesn't exist in main, use default branch
                    cur.close()
                    conn.close()
                    flash("Main branch database not configured. Using default branch.", "info")
                    branch_key = "pueblo"  # Fallback to pueblo
            except Exception as e:
                # If main database fails, fallback to default branch
                try:
                    cur.close()
                    conn.close()
                except:
                    pass
                branch_key = "pueblo"
        
        # Handle regular branch databases (including fallback from main)
        if branch_key not in BRANCH_DBS:
            flash("Invalid branch selected.", "error")
            return render_template("owner_register.html", branches=available_branches)
        
        conn = get_branch_connection(branch_key)
        cur = conn.cursor(dictionary=True)
        
        try:
            # Check if email already exists in this branch/database
            cur.execute("SELECT owner_id FROM Property_Owner WHERE email_address=%s", (email,))
            existing = cur.fetchone()
            if existing:
                flash("Email already registered in this branch.", "error")
                return render_template("owner_register.html", branches=available_branches)
            
            # Insert new owner
            cur.execute("""
                INSERT INTO Property_Owner (
                    first_name, middle_name, last_name, email_address, 
                    contact_number, password_hash, date_registered, is_active
                ) VALUES (%s, %s, %s, %s, %s, %s, NOW(), 1)
            """, (first_name, middle_name, last_name, email, phone, hashed))
            conn.commit()
            owner_id = cur.lastrowid
            
            flash("Registration successful! Please login.", "success")
            return redirect(url_for("user.login"))
        except Exception as e:
            conn.rollback()
            flash(f"Registration failed: {str(e)}", "error")
            return render_template("owner_register.html", branches=available_branches)
        finally:
            cur.close()
            conn.close()
    
    return render_template("owner_register.html", branches=available_branches)

@bp.route("/login", methods=["GET", "POST"])
def login():
    """Redirect to unified login page"""
    return redirect(url_for("user.login"))

@bp.route("/logout")
def logout():
    session.pop("owner_id", None)
    session.pop("owner_branch", None)
    session.pop("owner_name", None)
    return redirect(url_for("user.login"))

# ================= DASHBOARD =================

@bp.route("/dashboard")
def dashboard():
    if not require_owner_login():
        return redirect(url_for("user.login"))
    
    conn, branch_key = get_owner_connection()
    cur = conn.cursor(dictionary=True)
    
    owner_id = session["owner_id"]
    
    # Get owner's properties count
    cur.execute("SELECT COUNT(*) as count FROM Property WHERE owner_id=%s", (owner_id,))
    properties_count = cur.fetchone()["count"]
    
    # Get available properties count
    cur.execute("""
        SELECT COUNT(*) as count FROM Property 
        WHERE owner_id=%s AND status IN ('available', 'pending')
    """, (owner_id,))
    available_count = cur.fetchone()["count"]
    
    # Get recent properties
    cur.execute("""
        SELECT property_id, title, price, listing_type, status, date_posted
        FROM Property 
        WHERE owner_id=%s
        ORDER BY COALESCE(date_posted, '1970-01-01 00:00:00') DESC, property_id DESC
        LIMIT 5
    """, (owner_id,))
    recent_properties = cur.fetchall()
    
    cur.close()
    conn.close()
    
    return render_template("owner_dashboard.html", 
                         properties_count=properties_count,
                         available_count=available_count,
                         recent_properties=recent_properties,
                         branch_key=branch_key)

# ================= PROPERTIES =================

@bp.route("/properties")
def properties_list():
    if not require_owner_login():
        return redirect(url_for("user.login"))
    
    conn, branch_key = get_owner_connection()
    cur = conn.cursor(dictionary=True)
    
    owner_id = session["owner_id"]
    cur.execute("""
        SELECT property_id, title, price, listing_type, property_type, 
               status, date_posted, date_updated
        FROM Property 
        WHERE owner_id=%s
        ORDER BY COALESCE(date_posted, '1970-01-01 00:00:00') DESC, property_id DESC
    """, (owner_id,))
    properties = cur.fetchall()
    
    cur.close()
    conn.close()
    
    return render_template("owner_properties_list.html", properties=properties, branch_key=branch_key)

@bp.route("/properties/add", methods=["GET", "POST"])
def properties_add():
    if not require_owner_login():
        return redirect(url_for("user.login"))
    
    if request.method == "POST":
        title = request.form["title"]
        description = request.form.get("description", "")
        price = request.form["price"]
        listing_type = request.form["listing_type"]
        property_type = request.form.get("property_type") or None
        bedrooms = request.form.get("bedrooms") or None
        bathrooms = request.form.get("bathrooms") or None
        floor_area = request.form.get("floor_area") or None
        lot_area = request.form.get("lot_area") or None
        barangay = request.form.get("barangay") or None
        city = request.form.get("city") or "Cagayan de Oro"
        full_address = request.form.get("full_address") or None
        status = request.form.get("status", "pending")  # Default to pending for owner posts
        featured = request.form.get("featured", "0") == "1"
        
        owner_id = session["owner_id"]
        conn, branch_key = get_owner_connection()
        cur = conn.cursor()
        
        try:
            cur.execute("""
                INSERT INTO Property (owner_id, title, description, price, listing_type,
                                      property_type, bedrooms, bathrooms, floor_area, lot_area,
                                      barangay, city, full_address, status, featured, date_posted)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, NOW())
            """, (owner_id, title, description, price, listing_type, property_type, bedrooms, bathrooms,
                  floor_area, lot_area, barangay, city, full_address, status, featured))
            conn.commit()
            flash("Property posted successfully! It will be reviewed before being made public.", "success")
        except Exception as e:
            conn.rollback()
            flash(f"Failed to post property: {str(e)}", "error")
        finally:
            cur.close()
            conn.close()
        
        return redirect(url_for("owner.properties_list"))
    
    return render_template("owner_property_form.html", action="Add", prop=None)

@bp.route("/properties/<int:property_id>/edit", methods=["GET", "POST"])
def properties_edit(property_id):
    if not require_owner_login():
        return redirect(url_for("user.login"))
    
    owner_id = session["owner_id"]
    conn, branch_key = get_owner_connection()
    cur = conn.cursor(dictionary=True)
    
    # Verify property belongs to this owner
    cur.execute("SELECT * FROM Property WHERE property_id=%s AND owner_id=%s", (property_id, owner_id))
    prop = cur.fetchone()
    
    if not prop:
        cur.close()
        conn.close()
        flash("Property not found or you don't have permission to edit it.", "error")
        return redirect(url_for("owner.properties_list"))
    
    if request.method == "POST":
        title = request.form["title"]
        description = request.form.get("description", "")
        price = request.form["price"]
        listing_type = request.form["listing_type"]
        property_type = request.form.get("property_type") or None
        bedrooms = request.form.get("bedrooms") or None
        bathrooms = request.form.get("bathrooms") or None
        floor_area = request.form.get("floor_area") or None
        lot_area = request.form.get("lot_area") or None
        barangay = request.form.get("barangay") or None
        city = request.form.get("city") or "Cagayan de Oro"
        full_address = request.form.get("full_address") or None
        status = request.form["status"]
        featured = request.form.get("featured", "0") == "1"
        
        try:
            cur.execute("""
                UPDATE Property 
                SET title=%s, description=%s, price=%s, listing_type=%s,
                    property_type=%s, bedrooms=%s, bathrooms=%s, floor_area=%s, 
                    lot_area=%s, barangay=%s, city=%s, full_address=%s, 
                    status=%s, featured=%s, date_updated=NOW()
                WHERE property_id=%s AND owner_id=%s
            """, (title, description, price, listing_type, property_type, bedrooms, bathrooms,
                  floor_area, lot_area, barangay, city, full_address, status, featured, 
                  property_id, owner_id))
            conn.commit()
            flash("Property updated successfully.", "success")
        except Exception as e:
            conn.rollback()
            flash(f"Failed to update property: {str(e)}", "error")
        finally:
            cur.close()
            conn.close()
        
        return redirect(url_for("owner.properties_list"))
    
    cur.close()
    conn.close()
    return render_template("owner_property_form.html", action="Edit", prop=prop)

@bp.route("/properties/<int:property_id>/delete", methods=["POST"])
def properties_delete(property_id):
    if not require_owner_login():
        return redirect(url_for("user.login"))
    
    owner_id = session["owner_id"]
    conn, branch_key = get_owner_connection()
    cur = conn.cursor()
    
    # Verify property belongs to this owner
    cur.execute("SELECT owner_id FROM Property WHERE property_id=%s", (property_id,))
    prop = cur.fetchone()
    
    if not prop or prop[0] != owner_id:
        cur.close()
        conn.close()
        flash("Property not found or you don't have permission to delete it.", "error")
        return redirect(url_for("owner.properties_list"))
    
    try:
        cur.execute("DELETE FROM Property WHERE property_id=%s AND owner_id=%s", (property_id, owner_id))
        conn.commit()
        flash("Property deleted successfully.", "success")
    except Exception as e:
        conn.rollback()
        flash(f"Failed to delete property: {str(e)}", "error")
    finally:
        cur.close()
        conn.close()
    
    return redirect(url_for("owner.properties_list"))

