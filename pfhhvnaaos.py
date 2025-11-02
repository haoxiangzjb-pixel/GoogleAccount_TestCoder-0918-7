import pymongo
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
