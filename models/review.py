from utils.db import get_connection


class Review:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM reviews")

        reviews = cursor.fetchall()

        cursor.close()
        conn.close()

        return reviews