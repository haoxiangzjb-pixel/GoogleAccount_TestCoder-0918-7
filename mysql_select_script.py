import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host='localhost',  # Change this to your MySQL host
            database='your_database',  # Change this to your database name
            user='your_username',  # Change this to your MySQL username
            password='your_password'  # Change this to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (modify this query as needed)
            query = "SELECT * FROM your_table LIMIT 10;"  # Change this to your table
            cursor.execute(query)
            
            # Fetch all results
            records = cursor.fetchall()
            
            # Print the results
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    execute_mysql_select()
    
    # Generate and print a random filename suggestion
    random_file = generate_random_filename()
    print(f"Suggested random filename: {random_file}")