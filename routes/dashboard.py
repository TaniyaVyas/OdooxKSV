from flask import Blueprint, jsonify
from utils.db import get_connection

dashboard_bp = Blueprint("dashboard_bp", __name__)

@dashboard_bp.route("/dashboard", methods=["GET"])
def dashboard():

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("SELECT COUNT(*) FROM vendors")
    vendors = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM products")
    products = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM requirements")
    requirements = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM quotations")
    quotations = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM orders")
    orders = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM reviews")
    reviews = cursor.fetchone()[0]

    cursor.execute("SELECT COUNT(*) FROM notifications")
    notifications = cursor.fetchone()[0]

    cursor.close()
    conn.close()

    return jsonify({
        "vendors": vendors,
        "products": products,
        "requirements": requirements,
        "quotations": quotations,
        "orders": orders,
        "reviews": reviews,
        "notifications": notifications
    })