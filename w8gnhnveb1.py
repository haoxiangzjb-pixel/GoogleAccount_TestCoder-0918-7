#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    # Database connection parameters - these can be configured via environment variables
    db_config = {
        'host': os.getenv('DB_HOST', 'localhost'),
        'database': os.getenv('DB_NAME', 'postgres'),
        'user': os.getenv('DB_USER', 'postgres'),
        'password': os.getenv('DB_PASSWORD', 'password'),
        'port': os.getenv('DB_PORT', '5432')
    }
    
    try:
        # Establish the connection
        print("Attempting to connect to PostgreSQL database...")
        connection = psycopg2.connect(**db_config)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Additional example: List all tables in the database
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        if tables:
            print(f"Tables in the database: {[table[0] for table in tables]}")
        else:
            print("No tables found in the public schema.")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        print("PostgreSQL connection closed.")
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"Unexpected error occurred: {e}")
        return False


def execute_query(connection, query, params=None):
    """
    Execute a SQL query with optional parameters
    """
    try:
        cursor = connection.cursor()
        if params:
            cursor.execute(query, params)
        else:
            cursor.execute(query)
        
        # If it's a SELECT query, fetch the results
        if query.strip().upper().startswith('SELECT'):
            results = cursor.fetchall()
            return results
        else:
            # For INSERT, UPDATE, DELETE queries
            connection.commit()
            return cursor.rowcount
        
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        connection.rollback()
        return None
    finally:
        cursor.close()


if __name__ == "__main__":
    connect_to_postgresql()