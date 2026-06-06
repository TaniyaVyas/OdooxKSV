from flask import Blueprint, jsonify
from models.vender import Vender

vendor_bp = Blueprint("vendor_bp", __name__)


@vendor_bp.route("/vendors", methods=["GET"])
def get_vendors():

    vendors = Vender.get_all()

    return jsonify(vendors)