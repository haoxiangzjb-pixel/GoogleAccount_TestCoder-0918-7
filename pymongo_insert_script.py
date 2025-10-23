import random
import string
import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def simulate_mongodb_insert():
    """Simulate inserting a document to MongoDB"""
    # Simulated document
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": datetime.datetime.now().isoformat()
    }
    
    # Simulate insertion by generating a random ID
    simulated_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
    
    print(f"Simulated document insertion with ID: {simulated_id}")
    return simulated_id, document

def main():
    print("Starting PyMongo insert simulation...")
    
    # Simulate inserting a document
    inserted_id, document = simulate_mongodb_insert()
    
    if inserted_id:
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create the content for the new file
        file_content = f'''# This is a randomly generated Python file
# Generated after simulated MongoDB insertion
# Inserted document ID: {inserted_id}
# Document details: {document}

print("This file was randomly generated after inserting a document to MongoDB")
print("Document ID: {inserted_id}")
print("Document: {document}")
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(file_content)
        
        print(f"Random Python file created: {random_filename}")
        print(f"Content saved to {random_filename}:")
        print(file_content)
    else:
        print("Script completed without insertion.")

if __name__ == "__main__":
    main()