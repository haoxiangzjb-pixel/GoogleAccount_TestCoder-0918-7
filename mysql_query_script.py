import mysql.connector
import random
import string

def execute_mysql_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Establish connection to MySQL database
        # Replace these connection parameters with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        cursor = connection.cursor()
        
        # Example SELECT query - replace this with your actual query
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
        
        cursor.execute(select_query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        # Print the records
        for record in records:
            print(record)
            
        print(f"Total records fetched: {cursor.rowcount}")
        
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select_query()