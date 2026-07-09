import os
import mysql.connector

DB_CONFIG = {
    "host": os.environ.get("DB_HOST", "localhost"),
    "user": os.environ.get("DB_USER", "root"),
    "password": os.environ.get("DB_PASSWORD", "12345678cz"),
    "database": os.environ.get("DB_NAME", "grocery"),
}


def get_connection():
    """Open a fresh connection. Kept simple (one connection per request)
    so it mirrors the original script's single mysql.connector usage
    but stays safe across Flask's multi-request/threaded server."""
    return mysql.connector.connect(**DB_CONFIG)
