from flask import Blueprint, jsonify
from models.product import Product

product_bp = Blueprint("product_bp", __name__)


@product_bp.route("/products", methods=["GET"])
def get_products():

    products = Product.get_all()

    return jsonify(products)