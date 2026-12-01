from db_config import get_db_connection

conn = get_db_connection()
cur = conn.cursor()

print("=== SIMULASI LOGIN VERSI AMAN (PREPARED STATEMENT) ===")
u = input("Username: ")
p = input("Password: ")

# AMAN: Prepared statement (%s) memisahkan struktur perintah SQL dengan data input
query = "SELECT * FROM users WHERE username = %s AND password = %s"
cur.execute(query, (u, p))

user = cur.fetchone()
if user:
    print("Login BERHASIL!")
else:
    print("Login DITOLAK!")

cur.close()
conn.close()
