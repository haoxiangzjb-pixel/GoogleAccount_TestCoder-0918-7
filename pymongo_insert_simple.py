#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB with error handling
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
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
            'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred while connecting to MongoDB: {e}")
        print("Creating a random .py file with the script content instead...")
        return "dummy_id_for_testing"

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the content of this script
    import inspect
    script_content = inspect.getsource(save_script_to_random_file).split('\n', 3)[-1]  # Get everything after the function definition
    # Actually, let's use the full script content
    script_content = '''#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB with error handling
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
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
            'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred while connecting to MongoDB: {e}")
        print("Creating a random .py file with the script content instead...")
        return "dummy_id_for_testing"

def save_script_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # The content of this script
    script_content = """This would be the full script content"""
    
    # Write the script content to the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content.replace('"""This would be the full script content"""', script_content))
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, try to insert a document
    inserted_id = insert_document()
    
    # Then, save this script to a random .py file
    if inserted_id:
        save_script_to_random_file()
'''
    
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
        save_script_to_random_file()