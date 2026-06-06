from flask import Blueprint, jsonify
from models.notification import Notification

notification_bp = Blueprint(
    "notification_bp",
    __name__
)


@notification_bp.route(
    "/notifications",
    methods=["GET"]
)
def get_notifications():

    notifications = Notification.get_all()

    return jsonify(notifications)