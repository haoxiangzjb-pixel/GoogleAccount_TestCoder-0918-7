import mysql.connector
from mysql.connector import Error
import os
import random
import string

def execute_mysql_select():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Database connection parameters
        # These can be modified based on your MySQL setup
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),  # Use environment variable or default to localhost
            database=os.getenv('DB_NAME', 'testdb'),  # Use environment variable or default to testdb
            user=os.getenv('DB_USER', 'root'),        # Use environment variable or default to root
            password=os.getenv('DB_PASSWORD', '')     # Use environment variable or default to empty string
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM users LIMIT 10;"  # Change 'users' to your table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("\nPrinting each record:")
            
            for row in records:
                print(row)
                
            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"\nColumn names: {column_names}")
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

def generate_random_table_query():
    """
    Generates a random table name and creates a sample query
    """
    letters = string.ascii_lowercase
    table_name = ''.join(random.choice(letters) for i in range(8))
    query = f"SELECT * FROM {table_name};"
    return query

if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    execute_mysql_select()
    
    # Example of generating a random table query
    random_query = generate_random_table_query()
    print(f"\nExample random table query: {random_query}")