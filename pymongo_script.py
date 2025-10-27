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
        # Connect to MongoDB (assuming local installation with default settings)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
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

def create_random_py_file():
    """Create a new Python file with the PyMongo script"""
    script_content = '''import pymongo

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
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document first
    inserted_id = insert_document()
    
    # Create the random Python file
    random_file = create_random_py_file()
    
    print(f"Operation completed. Document inserted (ID: {inserted_id}) and script saved to {random_file}")