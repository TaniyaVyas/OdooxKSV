from flask import Blueprint, jsonify
from models.review import Review

review_bp = Blueprint("review_bp", __name__)

@review_bp.route("/reviews", methods=["GET"])
def get_reviews():

    reviews = Review.get_all()

    return jsonify(reviews)