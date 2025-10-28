#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_select():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified or read from environment variables
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Establish database connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print column names
            column_names = [i[0] for i in cursor.description]
            print(f"Columns: {column_names}")
            
            # Print records
            print(f"Total number of records: {len(records)}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")


def select_with_conditions(table_name, conditions=None):
    """
    Execute a SELECT query with optional WHERE conditions
    
    Args:
        table_name (str): Name of the table to query
        conditions (dict): Dictionary of column-value pairs for WHERE clause
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Establish database connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Connected to MySQL database: {database}")
            cursor = connection.cursor()
            
            # Build query with conditions
            if conditions:
                where_clause = " AND ".join([f"{col} = %s" for col in conditions.keys()])
                select_query = f"SELECT * FROM {table_name} WHERE {where_clause};"
                cursor.execute(select_query, tuple(conditions.values()))
            else:
                select_query = f"SELECT * FROM {table_name};"
                cursor.execute(select_query)
            
            records = cursor.fetchall()
            
            # Print results
            column_names = [i[0] for i in cursor.description]
            print(f"Columns: {column_names}")
            print(f"Total records: {len(records)}")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")


if __name__ == "__main__":
    print("MySQL SELECT Query Script")
    print("=" * 30)
    
    # Example 1: Basic SELECT
    print("\\nExample 1: Basic SELECT query")
    connect_and_select()
    
    # Example 2: SELECT with conditions
    print("\\nExample 2: SELECT with conditions")
    # Uncomment the following lines and modify as needed:
    # conditions = {"status": "active", "age": 25}
    # select_with_conditions("users", conditions)