from flask import Blueprint, jsonify
from models.order import Order

order_bp = Blueprint("order_bp", __name__)


@order_bp.route("/orders", methods=["GET"])
def get_orders():

    orders = Order.get_all()

    return jsonify(orders)