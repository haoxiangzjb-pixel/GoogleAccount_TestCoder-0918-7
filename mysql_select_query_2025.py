#!/usr/bin/env python3
"""
MySQL SELECT Query Script

This script demonstrates how to connect to a MySQL database and execute a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
import sys


def connect_and_select(host, database, user, password, query):
    """
    Connect to MySQL database and execute a SELECT query
    
    Args:
        host (str): MySQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        query (str): SELECT query to execute
    
    Returns:
        list: Query results
    """
    connection = None
    cursor = None
    results = []
    
    try:
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Execute SELECT query
            cursor.execute(query)
            
            # Fetch all results
            results = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            print("-" * 50)
            
            # Print results
            for row in results:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("\nMySQL connection is closed")
    
    return results


def main():
    """
    Main function to execute the SELECT query
    """
    # Configuration - you can set these as environment variables
    config = {
        'host': os.getenv('MYSQL_HOST', 'localhost'),
        'database': os.getenv('MYSQL_DATABASE', 'testdb'),
        'user': os.getenv('MYSQL_USER', 'root'),
        'password': os.getenv('MYSQL_PASSWORD', 'password'),
    }
    
    # Example SELECT query
    select_query = "SELECT * FROM users LIMIT 10;"  # Modify this query as needed
    
    print("Executing MySQL SELECT query...")
    print(f"Query: {select_query}")
    print(f"Connecting to: {config['host']}/{config['database']}")
    
    results = connect_and_select(
        config['host'],
        config['database'],
        config['user'],
        config['password'],
        select_query
    )
    
    if results:
        print(f"\nQuery executed successfully. Retrieved {len(results)} rows.")
    else:
        print("\nQuery execution failed or returned no results.")


if __name__ == "__main__":
    main()