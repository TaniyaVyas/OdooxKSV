from flask import Flask, jsonify, request
from flask_cors import CORS
import logging
from datetime import datetime

# Import all route blueprints
from routes.auth import auth_bp
from routes.vender import vendor_bp
from routes.product import product_bp
from routes.user import user_bp
from routes.order import order_bp
from routes.requirement import requirement_bp
from routes.quotation import quotation_bp
from routes.review import review_bp
from routes.notification import notification_bp
from routes.recommendation import recommendation_bp
from routes.vendor_performance import vendor_performance_bp
from routes.dashboard import dashboard_bp

# Initialize Flask app
app = Flask(__name__)
app.config['JSON_SORT_KEYS'] = False

# Enable CORS for Frontend ↔ Backend Communication
CORS(app, resources={
    r"/*": {
        "origins": "*",
        "methods": ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
        "allow_headers": ["Content-Type", "Authorization"]
    }
})

# Setup logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# ============================================
# REGISTER ALL ROUTE BLUEPRINTS
# ============================================

# Authentication Routes
app.register_blueprint(auth_bp, url_prefix="")

# Core Business Routes
app.register_blueprint(vendor_bp, url_prefix="")
app.register_blueprint(product_bp, url_prefix="")
app.register_blueprint(user_bp, url_prefix="")
app.register_blueprint(order_bp, url_prefix="")

# Additional Business Logic Routes
app.register_blueprint(requirement_bp, url_prefix="")
app.register_blueprint(quotation_bp, url_prefix="")
app.register_blueprint(review_bp, url_prefix="")

# System Routes
app.register_blueprint(notification_bp, url_prefix="")
app.register_blueprint(recommendation_bp, url_prefix="")
app.register_blueprint(vendor_performance_bp, url_prefix="")
app.register_blueprint(dashboard_bp, url_prefix="")

# ============================================
# HEALTH CHECK ENDPOINTS
# ============================================

@app.route("/health", methods=["GET"])
def health():
    """System health check endpoint"""
    return jsonify({
        "status": "healthy",
        "project": "VendorBridge",
        "timestamp": datetime.utcnow().isoformat()
    }), 200

@app.route("/api/status", methods=["GET"])
def status():
    """Detailed API status"""
    return jsonify({
        "service": "VendorBridge API",
        "status": "active",
        "version": "1.0",
        "backend": "Flask",
        "database": "MySQL",
        "timestamp": datetime.utcnow().isoformat()
    }), 200

# ============================================
# ERROR HANDLERS
# ============================================

@app.errorhandler(404)
def not_found(error):
    """Handle 404 - Not Found"""
    return jsonify({
        "error": "Endpoint not found",
        "status": 404,
        "message": str(error)
    }), 404

@app.errorhandler(500)
def internal_error(error):
    """Handle 500 - Internal Server Error"""
    logger.error(f"Internal Server Error: {str(error)}")
    return jsonify({
        "error": "Internal server error",
        "status": 500,
        "message": "An unexpected error occurred"
    }), 500

@app.errorhandler(403)
def forbidden(error):
    """Handle 403 - Forbidden"""
    return jsonify({
        "error": "Forbidden",
        "status": 403,
        "message": str(error)
    }), 403

# ============================================
# REQUEST/RESPONSE LOGGING
# ============================================

@app.before_request
def log_request():
    """Log incoming requests"""
    logger.info(f"📥 {request.method} {request.path}")

@app.after_request
def log_response(response):
    """Log outgoing responses"""
    logger.info(f"📤 {response.status_code} {request.method} {request.path}")
    return response

# ============================================
# ROOT ENDPOINT
# ============================================

@app.route("/", methods=["GET"])
def home():
    """API root endpoint - serves information"""
    return jsonify({
        "project": "VendorBridge API",
        "description": "Complete B2B vendor management platform",
        "version": "1.0",
        "status": "running",
        "endpoints": {
            "health": "/health",
            "status": "/api/status",
            "auth": ["/auth/login", "/auth/signup", "/auth/verify"],
            "users": ["/users", "/user/<id>"],
            "vendors": ["/vendors", "/vendor/<id>"],
            "products": ["/products", "/product/<id>"],
            "orders": ["/orders", "/order/<id>"],
            "dashboard": "/dashboard"
        }
    }), 200

# ============================================
# APPLICATION ENTRY POINT
# ============================================

if __name__ == "__main__":
    logger.info("=" * 60)
    logger.info("🚀 Starting VendorBridge API Server")
    logger.info("=" * 60)
    logger.info("✅ All route blueprints registered")
    logger.info("✅ CORS enabled for frontend communication")
    logger.info("✅ Error handlers configured")
    logger.info("=" * 60)
    
    app.run(
        host="0.0.0.0",
        port=5000,
        debug=True,
        use_reloader=True
    )
