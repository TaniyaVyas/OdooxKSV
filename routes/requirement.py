from flask import Blueprint, jsonify
from models.requirement import Requirement

requirement_bp = Blueprint("requirement_bp", __name__)


@requirement_bp.route("/requirements", methods=["GET"])
def get_requirements():

    requirements = Requirement.get_all()

    return jsonify(requirements)