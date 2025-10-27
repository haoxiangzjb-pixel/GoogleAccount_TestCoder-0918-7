import pymongo

def insert_sample_document():
    try:
        # Connect to MongoDB
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document
        document = {
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "city": "San Francisco",
            "created_at": "2023-01-01"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close connection
        client.close()
        
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    insert_sample_document()
