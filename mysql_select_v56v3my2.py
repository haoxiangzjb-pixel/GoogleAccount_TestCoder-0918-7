#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def connect_to_mysql(
    host: str = "localhost", 
    database: str = "test", 
    user: str = "root", 
    password: str = ""
) -> Optional[mysql.connector.connection.MySQLConnection]:
    """
    Establish a connection to the MySQL database.
    
    Args:
        host: MySQL server host
        database: Database name
        user: Username
        password: Password
    
    Returns:
        MySQL connection object or None if connection fails
    """
    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None


def execute_select_query(connection: mysql.connector.connection.MySQLConnection, query: str) -> Optional[List[Tuple]]:
    """
    Execute a SELECT query on the provided MySQL connection.
    
    Args:
        connection: MySQL connection object
        query: SELECT SQL query to execute
    
    Returns:
        Query results as a list of tuples or None if query fails
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully: {query}")
        print(f"Number of records returned: {len(records)}")
        print(f"Columns: {column_names}")
        
        # Print the results
        for row in records:
            print(row)
        
        return records
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None
    finally:
        if cursor:
            cursor.close()


def main():
    """
    Main function to demonstrate MySQL SELECT query execution.
    """
    # Database connection parameters - you can modify these as needed
    db_config = {
        'host': os.getenv('MYSQL_HOST', 'localhost'),
        'database': os.getenv('MYSQL_DATABASE', 'test'),
        'user': os.getenv('MYSQL_USER', 'root'),
        'password': os.getenv('MYSQL_PASSWORD', '')
    }
    
    # Establish connection
    connection = connect_to_mysql(**db_config)
    
    if connection:
        try:
            # Example SELECT query - modify this query as needed
            select_query = "SELECT * FROM users LIMIT 10;"  # Change 'users' to your table name
            
            # Execute the SELECT query
            results = execute_select_query(connection, select_query)
            
            if results:
                print("\nQuery results:")
                for row in results:
                    print(row)
            else:
                print("No results returned or query failed.")
                
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection is closed.")


if __name__ == "__main__":
    main()