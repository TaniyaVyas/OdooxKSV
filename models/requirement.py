from utils.db import get_connection


class Requirement:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM requirements")

        requirements = cursor.fetchall()

        cursor.close()
        conn.close()

        return requirements