from utils.db import get_connection

class Order:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM orders")

        orders = cursor.fetchall()

        cursor.close()
        conn.close()

        return orders