from flask import Blueprint, request, jsonify
from utils.db import get_connection
import jwt
import os
from datetime import datetime, timedelta

auth_bp = Blueprint("auth_bp", __name__)

SECRET_KEY = os.environ.get("SECRET_KEY", "vendorbridge-secret-key-2024")


@auth_bp.route("/auth/login", methods=["POST"])
def login():
    try:
        data = request.get_json()
        email = data.get("email")
        password = data.get("password")

        if not email or not password:
            return jsonify({"error": "Email and password required"}), 400

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
        user = cursor.fetchone()

        cursor.close()
        conn.close()

        if not user:
            return jsonify({"error": "Invalid credentials"}), 401

        # For demo purposes, since we don't have password hashing in existing data
        # We'll check the password field directly
        if user.get("password") != password:
            return jsonify({"error": "Invalid credentials"}), 401

        # Generate JWT token
        token = jwt.encode(
            {
                "user_id": user.get("id"),
                "email": email,
                "role": user.get("role", "buyer"),
                "exp": datetime.utcnow() + timedelta(hours=24)
            },
            SECRET_KEY,
            algorithm="HS256"
        )

        return jsonify({
            "success": True,
            "token": token,
            "user": {
                "id": user.get("id"),
                "email": user.get("email"),
                "name": user.get("name"),
                "role": user.get("role", "buyer")
            }
        }), 200

    except Exception as e:
        return jsonify({"error": str(e)}), 500


@auth_bp.route("/auth/signup", methods=["POST"])
def signup():
    try:
        data = request.get_json()
        name = data.get("name")
        company = data.get("company")
        email = data.get("email")
        phone = data.get("phone")
        password = data.get("password")
        confirm_password = data.get("confirm_password")
        role = data.get("role", "buyer")

        # Validation
        if not all([name, company, email, phone, password, confirm_password, role]):
            return jsonify({"error": "All fields are required"}), 400

        if password != confirm_password:
            return jsonify({"error": "Passwords do not match"}), 400

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        # Check if email already exists
        cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
        existing_user = cursor.fetchone()

        if existing_user:
            cursor.close()
            conn.close()
            return jsonify({"error": "Email already registered"}), 409

        # Insert new user
        insert_query = """
            INSERT INTO users (name, company, email, phone, password, role, created_at)
            VALUES (%s, %s, %s, %s, %s, %s, NOW())
        """

        cursor.execute(insert_query, (name, company, email, phone, password, role))
        conn.commit()

        # Get the inserted user
        cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
        new_user = cursor.fetchone()

        cursor.close()
        conn.close()

        # Generate JWT token
        token = jwt.encode(
            {
                "user_id": new_user.get("id"),
                "email": email,
                "role": role,
                "exp": datetime.utcnow() + timedelta(hours=24)
            },
            SECRET_KEY,
            algorithm="HS256"
        )

        return jsonify({
            "success": True,
            "token": token,
            "user": {
                "id": new_user.get("id"),
                "email": new_user.get("email"),
                "name": new_user.get("name"),
                "role": new_user.get("role")
            }
        }), 201

    except Exception as e:
        return jsonify({"error": str(e)}), 500


@auth_bp.route("/auth/verify", methods=["POST"])
def verify_token():
    try:
        auth_header = request.headers.get("Authorization")

        if not auth_header:
            return jsonify({"error": "No token provided"}), 401

        try:
            token = auth_header.split(" ")[1]
        except IndexError:
            return jsonify({"error": "Invalid token format"}), 401

        payload = jwt.decode(token, SECRET_KEY, algorithms=["HS256"])

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM users WHERE id = %s", (payload["user_id"],))
        user = cursor.fetchone()

        cursor.close()
        conn.close()

        if not user:
            return jsonify({"error": "User not found"}), 404

        return jsonify({
            "success": True,
            "user": {
                "id": user.get("id"),
                "email": user.get("email"),
                "name": user.get("name"),
                "role": user.get("role")
            }
        }), 200

    except jwt.ExpiredSignatureError:
        return jsonify({"error": "Token expired"}), 401
    except jwt.InvalidTokenError:
        return jsonify({"error": "Invalid token"}), 401
    except Exception as e:
        return jsonify({"error": str(e)}), 500
