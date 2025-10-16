# Auto-generated PyMongo insert script
# Generated on 2025-10-16 02:50:57.086577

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
        document = {
            "name": "Sample User",
            "timestamp": datetime.now(),
            "random_value": random.randint(1, 100),
            "description": "This document was inserted by a randomly named script"
        }
        
        # Insert document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close connection
        client.close()
        
    except pymongo.errors.ConnectionFailure:
        print("Failed to connect to MongoDB. Make sure MongoDB is running.")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    print("Running PyMongo insert operation...")
    insert_sample_document()
    print("Operation completed.")
