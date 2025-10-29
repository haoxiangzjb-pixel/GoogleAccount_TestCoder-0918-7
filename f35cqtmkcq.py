import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Check if MongoDB is available
        client.server_info()  # Will raise an exception if MongoDB is not available
        
        # Create/access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2025-10-29T10:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        print("Creating a sample document insertion simulation instead...")
        
        # Simulate document insertion
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2025-10-29T10:00:00Z",
            "simulated_id": ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))  # Simulate MongoDB ObjectId
        }
        print(f"Simulated document insertion: {sample_document}")
        return sample_document.get("simulated_id")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    insert_document()
