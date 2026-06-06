from utils.db import get_connection


class Vender:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        query = "SELECT * FROM vendors"

        cursor.execute(query)

        vendors = cursor.fetchall()

        cursor.close()
        conn.close()

        return vendors