from utils.db import get_connection


class Notification:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM notifications")

        notifications = cursor.fetchall()

        cursor.close()
        conn.close()

        return notifications