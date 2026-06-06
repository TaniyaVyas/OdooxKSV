from utils.db import get_connection


class User:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM users")

        users = cursor.fetchall()

        cursor.close()
        conn.close()

        return users