from flask import Blueprint, jsonify
from models.vendor_performance import VendorPerformance

vendor_performance_bp = Blueprint(
    "vendor_performance_bp",
    __name__
)


@vendor_performance_bp.route(
    "/vendor-performance",
    methods=["GET"]
)
def get_vendor_performance():

    data = VendorPerformance.get_all()

    return jsonify(data)