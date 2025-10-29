#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access database
    db = client['sample_db']
    
    # Create/access collection
    collection = db['sample_collection']
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-10-29"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    try:
        # Insert the document
        doc_id = insert_document()
        print("Document insertion completed successfully!")
    except Exception as e:
        print(f"Could not connect to MongoDB or insert document: {e}")
        print("This is expected if MongoDB is not running.")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Read the current script
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as output_file:
        output_file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")