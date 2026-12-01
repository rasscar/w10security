import os
import getpass
import psycopg2

def load_local_env(env_path=".env"):
    """Membaca file .env secara otomatis tanpa bergantung pada library eksternal."""
    if os.path.exists(env_path):
        with open(env_path, "r", encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#") and "=" in line:
                    key, val = line.split("=", 1)
                    os.environ.setdefault(key.strip(), val.strip().strip('"').strip("'"))

def get_db_connection():
    """Membuka koneksi PostgreSQL berdasarkan .env, environment variable, atau input interaktif."""
    load_local_env()
    host = os.getenv("DB_HOST", "localhost")
    port = os.getenv("DB_PORT", "5432")
    dbname = os.getenv("DB_NAME", "klinik_sehat")
    user = os.getenv("DB_USER", "postgres")
    password = os.getenv("DB_PASSWORD")

    if not password:
        password = getpass.getpass(f"Masukkan password database untuk user '{user}': ")

    return psycopg2.connect(
        host=host,
        port=port,
        database=dbname,
        user=user,
        password=password
    )
