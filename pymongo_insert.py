import pymongo
import random
import string
import os

# Create a random filename
def generate_random_filename():
    while True:
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
        filename = f"{random_name}.py"
        if not os.path.exists(filename):
            return filename

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or connect to a database
    db = client["sample_database"]
    
    # Create or connect to a collection
    collection = db["sample_collection"]
    
    # Create a sample document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] == 1.0 else None
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred during MongoDB operations: {e}")

# Create the script content that will be saved to a random file
script_content = '''import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")
db = client["sample_database"]
collection = db["sample_collection"]

# Insert a document
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 25,
    "city": "San Francisco"
}

result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")
'''

# Generate random filename and save the script
random_filename = generate_random_filename()

with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script saved to {random_filename}")