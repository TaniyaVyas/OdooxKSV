from utils.db import get_connection


class Product:

    @staticmethod
    def get_all():

        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute("SELECT * FROM products")

        products = cursor.fetchall()

        cursor.close()
        conn.close()

        return products