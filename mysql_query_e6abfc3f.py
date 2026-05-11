#!/usr/bin/env python3
"""
MySQL SELECT Query Executor

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error


def execute_select_query(host, database, user, password, query, port=3306):
    """
    Execute a SELECT query on MySQL database.
    
    Args:
        host (str): MySQL server hostname
        database (str): Database name
        user (str): MySQL username
        password (str): MySQL password
        query (str): SELECT query to execute
        port (int): MySQL port number (default: 3306)
    
    Returns:
        list: List of tuples containing the query results
    """
    connection = None
    cursor = None
    
    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Connected to MySQL database '{database}' on {host}:{port}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute the SELECT query
            cursor.execute(query)
            
            # Fetch all results
            results = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            
            # Print results
            print(f"\nQuery: {query}")
            print(f"\nColumns: {', '.join(column_names)}")
            print(f"Rows returned: {len(results)}\n")
            
            # Display results
            for row in results:
                print(row)
            
            return results
            
    except Error as e:
        print(f"MySQL Error: {e}")
        return None
    
    finally:
        # Close cursor and connection
        if cursor is not None:
            cursor.close()
        if connection is not None and connection.is_connected():
            connection.close()
            print("\nMySQL connection closed.")


if __name__ == "__main__":
    # Configuration - Update these values with your MySQL credentials
    DB_CONFIG = {
        'host': 'localhost',
        'database': 'your_database_name',
        'user': 'your_username',
        'password': 'your_password',
        'port': 3306
    }
    
    # Example SELECT query - Modify this query as needed
    SELECT_QUERY = "SELECT * FROM your_table_name LIMIT 10"
    
    # Execute the query
    print("=" * 50)
    print("MySQL SELECT Query Executor")
    print("=" * 50)
    
    results = execute_select_query(
        host=DB_CONFIG['host'],
        database=DB_CONFIG['database'],
        user=DB_CONFIG['user'],
        password=DB_CONFIG['password'],
        query=SELECT_QUERY,
        port=DB_CONFIG['port']
    )
    
    if results:
        print("\nQuery executed successfully!")
    else:
        print("\nQuery execution failed.")
