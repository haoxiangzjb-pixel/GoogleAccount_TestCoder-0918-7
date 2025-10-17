#!/usr/bin/env python3
"""
A clean Python script that uses Requests to call a REST API
and save itself to a randomly named .py file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def main():
    # Using a public API for demonstration (JSONPlaceholder)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Read this script's content
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving script to randomly named file: {random_filename}")
        
        # Save this script to the randomly named file
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"Script saved successfully to {random_filename}")
    else:
        print("Failed to retrieve data from the API.")

if __name__ == "__main__":
    main()