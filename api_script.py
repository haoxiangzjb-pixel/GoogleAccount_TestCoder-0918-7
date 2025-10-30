import requests
import json
import tempfile
import os

def call_rest_api():
    """Function to call a REST API and save response to a randomly named .py file"""
    try:
        # Example API call - using JSONPlaceholder as a demo
        response = requests.get('https://jsonplaceholder.typicode.com/posts/1')
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Get the API response data
        data = response.json()
        
        # Create the content for the new Python file
        file_content = f'''# This file was generated from API response
# API endpoint: https://jsonplaceholder.typicode.com/posts/1
# Response data:

api_response = {json.dumps(data, indent=2)}

print("API Response Data:")
for key, value in api_response.items():
    print(f"{{key}}: {{value}}")
'''
        
        # Generate a random filename with .py extension
        with tempfile.NamedTemporaryFile(mode='w', suffix='.py', delete=False) as temp_file:
            temp_file.write(file_content)
            random_filename = temp_file.name
            
        print(f"API call successful! Data saved to randomly named file: {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()