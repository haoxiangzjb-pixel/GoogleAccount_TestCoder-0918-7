import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_sqlite_table():
    # Connect to SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create table with the random name
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE
        )
    ''')
    
    # Commit the changes
    conn.commit()
    
    # Close the connection
    conn.close()
    
    print(f"Table '{table_name}' created successfully!")

if __name__ == "__main__":
    create_sqlite_table()