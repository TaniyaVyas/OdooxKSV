from flask import Blueprint, jsonify
from models.recommendation import Recommendation

recommendation_bp = Blueprint(
    "recommendation_bp",
    __name__
)

@recommendation_bp.route("/recommendations")
def get_recommendations():

    recommendations = Recommendation.get_all()

    return jsonify(recommendations)