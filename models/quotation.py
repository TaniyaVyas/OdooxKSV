from utils.db import get_connection


class Quotation:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM quotations")

        quotations = cursor.fetchall()

        cursor.close()
        conn.close()

        return quotations