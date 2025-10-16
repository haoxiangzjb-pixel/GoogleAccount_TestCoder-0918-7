import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local MongoDB instance)
        # If you're using a remote MongoDB instance, replace 'localhost' with the appropriate host
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_database"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_script():
    """Create a new Python script with random name containing the insert function"""
    random_filename = generate_random_filename()
    
    script_content = f'''# Auto-generated PyMongo insert script
# Generated on {datetime.now()}

import pymongo
import random
import string
from datetime import datetime

def insert_sample_document():
    """Insert a sample document into MongoDB"""
    try:
        # Connect to MongoDB
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Access database and collection
        db = client["generated_database"]
        collection = db["generated_collection"]
        
        # Create sample document
        document = {{
            "name": "Sample User",
            "timestamp": datetime.now(),
            "random_value": random.randint(1, 100),
            "description": "This document was inserted by a randomly named script"
        }}
        
        # Insert document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Close connection
        client.close()
        
    except pymongo.errors.ConnectionFailure:
        print("Failed to connect to MongoDB. Make sure MongoDB is running.")
    except Exception as e:
        print(f"Error: {{e}}")

if __name__ == "__main__":
    print("Running PyMongo insert operation...")
    insert_sample_document()
    print("Operation completed.")
'''
    
    # Write the script to a randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created new script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document using the main function
    doc_id = insert_document()
    
    # Create a randomly named Python script regardless of database connection
    random_script_name = create_random_script()
    print(f"Successfully created randomly named script: {random_script_name}")
    
    if not doc_id:
        print("Note: Could not connect to MongoDB, but the random script was still created.")