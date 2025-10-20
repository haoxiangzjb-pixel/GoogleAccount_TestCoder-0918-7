#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(12))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=3000)
        
        # Create or connect to a database
        db = client['sample_database']
        
        # Create or connect to a collection
        collection = db['sample_collection']
        
        # Sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z',
            'random_suffix': ''.join(random.choices(string.ascii_letters + string.digits, k=6))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("This is expected if MongoDB is not running.")
        # Return a mock ID to continue with the file creation
        return f"mock_id_{random.randint(1000, 9999)}"

def get_script_content():
    """Get the content of this script"""
    with open(__file__, 'r') as f:
        content = f.read()
    return content

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the content of this script
    script_content = get_script_content()
    
    # Write the script content to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, try to insert a document
    inserted_id = insert_document()
    
    # Then, save this script to a random .py file
    if inserted_id:
        print("Proceeding to save script to a randomly named file...")
        random_file = save_script_to_random_file()
        print(f"Operation completed. Created file: {random_file}")