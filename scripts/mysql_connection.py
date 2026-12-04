
from pathlib import Path
import os

import mysql.connector
from dotenv import load_dotenv


PROJECT_ROOT = Path(__file__).resolve().parents[1]

load_dotenv(PROJECT_ROOT / ".env", interpolate=False)


def get_connection():
    connection = mysql.connector.connect(
        host=os.getenv("MYSQL_HOST"),
        port=int(os.getenv("MYSQL_PORT", "3306")),
        user=os.getenv("MYSQL_USER"),
        password=os.getenv("MYSQL_PASSWORD"),
        database=os.getenv("MYSQL_DATABASE")
    )

    return connection


if __name__ == "__main__":
    connection = get_connection()

    try:
        cursor = connection.cursor()

        print("MySQL connection: SUCCESS")

        cursor.execute("SELECT VERSION()")
        print("MySQL version:", cursor.fetchone()[0])

        cursor.execute("SELECT DATABASE()")
        print("Database:", cursor.fetchone()[0])

        cursor.execute("SELECT CURRENT_USER()")
        print("User:", cursor.fetchone()[0])

        cursor.execute("SHOW TABLES")

        print("\nAvailable tables:")

        for table in cursor.fetchall():
            print(table[0])

        cursor.close()

    finally:
        connection.close()
        print("\nConnection closed.")
