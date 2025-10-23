import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - these would typically come from environment variables
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection closed")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    if conn and cur:
        # Perform database operations here
        close_connection(conn, cur)