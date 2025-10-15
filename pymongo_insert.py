import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Sample PyMongo script to insert a document
def create_pymongo_script():
    script_content = '''import pymongo

# Connect to MongoDB (assuming local installation with default settings)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["sample_database"]

# Create or connect to a collection
collection = db["sample_collection"]

# Document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York"
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_document = collection.find_one({"name": "John Doe"})
print(f"Found document: {found_document}")

# Close the connection
client.close()
'''
    return script_content

# Generate random filename
random_filename = generate_random_filename()

# Create the PyMongo script
pymongo_script = create_pymongo_script()

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script created and saved as: {random_filename}")