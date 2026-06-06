from flask import Blueprint, jsonify
from models.quotation import Quotation

quotation_bp = Blueprint("quotation_bp", __name__)


@quotation_bp.route("/quotations", methods=["GET"])
def get_quotations():

    quotations = Quotation.get_all()

    return jsonify(quotations)