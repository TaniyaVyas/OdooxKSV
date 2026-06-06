from utils.db import get_connection


class Recommendation:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM recommendations")

        recommendations = cursor.fetchall()

        cursor.close()
        conn.close()

        return recommendations