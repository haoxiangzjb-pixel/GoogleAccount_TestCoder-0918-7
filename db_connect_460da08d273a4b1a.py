#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2.
Update the connection parameters below with your actual database credentials.
"""

import psycopg2
from psycopg2 import Error


def connect_to_postgresql():
    """Establish a connection to the PostgreSQL database."""
    # Connection parameters - update these with your actual credentials
    connection_params = {
        'host': 'localhost',
        'database': 'your_database_name',
        'user': 'your_username',
        'password': 'your_password',
        'port': '5432'
    }

    connection = None
    try:
        # Establish connection
        print("Connecting to PostgreSQL database...")
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a sample query to verify connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL!")
        print(f"Database version: {db_version[0]}")
        
        # Close the cursor
        cursor.close()
        
    except Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None
    
    return connection


if __name__ == "__main__":
    conn = connect_to_postgresql()
    
    if conn:
        # Perform your database operations here
        # Example: 
        # cursor = conn.cursor()
        # cursor.execute("SELECT * FROM your_table;")
        # results = cursor.fetchall()
        
        # Close the connection when done
        conn.close()
        print("Database connection closed.")
