#!/usr/bin/env python3
"""
Python script that creates a SQLite table.
This script demonstrates how to create a SQLite database and a sample table.
"""

import sqlite3
import os

def create_database_and_table():
    """
    Creates a SQLite database and a sample table.
    """
    # Define database name
    db_name = "sample_database.db"
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employees (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            position TEXT NOT NULL,
            salary REAL,
            hire_date TEXT
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'Software Engineer', 75000.0, '2023-01-15'),
        ('Jane Smith', 'Data Analyst', 65000.0, '2023-02-20'),
        ('Bob Johnson', 'Project Manager', 85000.0, '2023-03-10')
    ]
    
    cursor.executemany('''
        INSERT OR REPLACE INTO employees (name, position, salary, hire_date)
        VALUES (?, ?, ?, ?)
    ''', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    
    # Print confirmation
    print(f"Database '{db_name}' created successfully!")
    print(f"Table 'employees' created with {len(sample_data)} sample records.")
    
    # Show the data in the table
    cursor.execute("SELECT * FROM employees")
    rows = cursor.fetchall()
    
    print("\nContents of 'employees' table:")
    print("ID | Name | Position | Salary | Hire Date")
    print("-" * 50)
    for row in rows:
        print(f"{row[0]} | {row[1]} | {row[2]} | {row[3]} | {row[4]}")
    
    conn.close()

if __name__ == "__main__":
    create_database_and_table()