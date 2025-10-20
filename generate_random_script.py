#!/usr/bin/env python3
"""
A Python script that creates another Python script using Requests to call a REST API
and saves it with a randomly generated filename.
"""

import uuid
import os

def create_rest_api_script():
    """
    Creates a Python script that uses Requests to call a REST API
    """
    script_content = '''#!/usr/bin/env python3
"""
A REST API calling script with a random filename.
"""

import requests
import json

def fetch_api_data(url):
    """
    Fetch data from the specified API URL
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {{e}}")
        return None

def main():
    # Example API - you can replace this with any REST API endpoint
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from: {{api_url}}")
    data = fetch_api_data(api_url)
    
    if data:
        print("Data fetched successfully!")
        print("Full data:", json.dumps(data, indent=2))
    else:
        print("Failed to fetch data from the API")

if __name__ == "__main__":
    main()
'''

    # Generate a random filename with .py extension
    random_filename = str(uuid.uuid4()) + ".py"
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"REST API script created with random filename: {random_filename}")
    return random_filename

def main():
    print("Creating a Python script that calls a REST API with a random filename...")
    created_file = create_rest_api_script()
    print(f"Successfully created: {created_file}")

if __name__ == "__main__":
    main()