import mysql.connector
from mysql.connector import Error

def execute_mysql_select():
    """
    Connects to a MySQL database and executes a SELECT query.
    
    Replace the connection parameters with your actual database details.
    """
    connection = None
    try:
        # Replace these parameters with your actual database connection details
        connection = mysql.connector.connect(
            host='localhost',        # e.g., 'localhost' or an IP address
            database='your_db_name', # Replace with your database name
            user='your_username',    # Replace with your MySQL username
            password='your_password' # Replace with your MySQL password
        )

        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual table and query
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of rows: {cursor.rowcount}")
            print("\nPrinting each row:")
            for row in records:
                print(row)
                
            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"\nColumn names: {column_names}")

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed.")

def execute_parameterized_select():
    """
    Example of executing a parameterized SELECT query to prevent SQL injection.
    """
    connection = None
    try:
        connection = mysql.connector.connect(
            host='localhost',
            database='your_db_name',
            user='your_username',
            password='your_password'
        )

        if connection.is_connected():
            cursor = connection.cursor()
            
            # Parameterized query example
            select_query = "SELECT * FROM users WHERE age > %s;"
            age_threshold = 18
            
            cursor.execute(select_query, (age_threshold,))
            records = cursor.fetchall()
            
            print(f"\nUsers older than {age_threshold} years:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()

if __name__ == "__main__":
    execute_mysql_select()
    # Uncomment the line below to also run the parameterized query example
    # execute_parameterized_select()