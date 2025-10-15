import psycopg2
from psycopg2 import sql

def connect_to_db():
    """
    Connects to a PostgreSQL database using psycopg2.

    Replace the connection parameters with your actual database details.
    """
    try:
        # Replace these parameters with your actual database connection details
        connection = psycopg2.connect(
            host="localhost",      # e.g., "localhost" or an IP address
            database="your_db_name",
            user="your_username",
            password="your_password",
            port=5432              # Default PostgreSQL port
        )

        cursor = connection.cursor()
        print("Connected to PostgreSQL database!")

        # Example query (optional)
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")

        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed.")

    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL: {e}")
    except psycopg2.Error as e:
        print(f"General database error: {e}")

if __name__ == "__main__":
    connect_to_db()