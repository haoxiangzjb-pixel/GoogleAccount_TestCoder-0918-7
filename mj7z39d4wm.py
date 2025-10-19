import pymongo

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
