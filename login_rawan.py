from db_config import get_db_connection

conn = get_db_connection()
cur = conn.cursor()

print("=== SIMULASI LOGIN VERSI RAWAN (SQL INJECTION) ===")
u = input("Username: ")
p = input("Password: ")

# RAWAN: String concatenation langsung menggabungkan input pengguna ke dalam kueri SQL
query = f"SELECT * FROM users WHERE username = '{u}' AND password = '{p}'"
cur.execute(query)

user = cur.fetchone()
if user:
    print("Login BERHASIL!")
else:
    print("Login DITOLAK!")

cur.close()
conn.close()
