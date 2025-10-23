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
        # Connect to MongoDB (assuming default localhost:27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] else None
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

if __name__ == "__main__":
    inserted_id = insert_document()
    
    if inserted_id:
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create the content for the new file
        file_content = f'''# This is a randomly generated Python file
# Generated after successful MongoDB insertion
# Inserted document ID: {inserted_id}

print("This file was randomly generated after inserting a document to MongoDB")
print("Document ID: {inserted_id}")
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(file_content)
        
        print(f"Random Python file created: {random_filename}")
    else:
        print("Script completed without MongoDB insertion.")