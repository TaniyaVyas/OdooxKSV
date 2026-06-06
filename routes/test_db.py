import mysql.connector as mysql

conn = mysql.connect(
    host="127.0.0.1",
    user="root",
    password="1234",
    database="vendorxbridge"
)

cursor = conn.cursor()

cursor.execute("SHOW TABLES")

print(cursor.fetchall())

conn.close()