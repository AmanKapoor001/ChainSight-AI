import os

import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv


load_dotenv()


# MySQL database configuration
DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", "3306")),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD"),
    "database": os.getenv("DB_NAME", "smartsupply")
}


def get_connection():
    """
    Create and return a connection to the ChainSight AI MySQL database.
    """

    try:
        connection = mysql.connector.connect(**DB_CONFIG)

        if connection.is_connected():
            print("✅ Connected to ChainSight AI MySQL database")
            return connection

    except Error as e:
        print(f"❌ Database connection failed: {e}")

    return None