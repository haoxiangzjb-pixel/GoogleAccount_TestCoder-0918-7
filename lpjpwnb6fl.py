import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_db',    # Database name
            'user': 'your_username',  # Username
            'password': 'your_password',  # Password
            'port': '5432'           # Port number (default is 5432)
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        print("Connection closed.")
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None
    
    return conn

if __name__ == "__main__":
    connect_to_postgresql()