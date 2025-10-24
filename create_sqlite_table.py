import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_table_and_save_script():
    """Create a SQLite table and save the script with a random name."""
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Connect to SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create table
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE
        )
    ''')
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Table '{table_name}' created successfully in 'example.db'")

if __name__ == "__main__":
    create_table_and_save_script()