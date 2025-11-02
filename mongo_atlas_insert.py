import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB Atlas and insert a sample document"""
    try:
        # Connection string for MongoDB Atlas (replace with your own connection string)
        # For demonstration purposes, we'll use a placeholder connection string
        # In a real scenario, you would use: 
        # client = pymongo.MongoClient("mongodb+srv://username:password@cluster.mongodb.net/")
        print("This script demonstrates how to connect to MongoDB Atlas.")
        print("To use with a real MongoDB Atlas cluster, replace the connection string with your own.")
        
        # For now, we'll simulate the insertion process
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.now(),
            "status": "simulated_insert"
        }
        
        print(f"Simulated document insertion: {sample_document}")
        
        # Generate a fake ID for demonstration
        simulated_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
        
        print(f"Document 'inserted' with simulated ID: {simulated_id}")
        
        return simulated_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_with_mongodb_connection():
    """Create and save a PyMongo script with proper MongoDB Atlas connection to a random filename"""
    script_content = '''import pymongo
import random
import string
from datetime import datetime

def insert_document():
    """Connect to MongoDB Atlas and insert a sample document"""
    try:
        # Replace this connection string with your MongoDB Atlas connection string
        # Format: mongodb+srv://<username>:<password>@<cluster-url>/?retryWrites=true&w=majority
        connection_string = "mongodb+srv://<username>:<password>@<cluster-url>/?retryWrites=true&w=majority"
        
        # Create a MongoDB client
        client = pymongo.MongoClient(connection_string)
        
        # Create/access a database
        db = client["sample_database"]
        
        # Create/access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.now()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    insert_document()
'''
    
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Simulate document insertion
    doc_id = insert_document()
    
    # Save the actual PyMongo script with MongoDB Atlas connection to a random filename
    random_file = save_script_with_mongodb_connection()
    
    print(f"Operation completed. Simulated document ID: {doc_id}")
    print(f"PyMongo script saved as: {random_file}")