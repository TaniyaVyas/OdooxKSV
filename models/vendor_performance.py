from utils.db import get_connection


class VendorPerformance:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute(
            "SELECT * FROM vendor_performance"
        )

        data = cursor.fetchall()

        cursor.close()
        conn.close()

        return data