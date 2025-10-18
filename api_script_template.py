import requests
import json
import random
import string

def call_rest_api(url, method='GET', headers=None, data=None):
    """
    Makes a REST API call using the requests library
    """
    try:
        if method.upper() == 'GET':
            response = requests.get(url, headers=headers)
        elif method.upper() == 'POST':
            response = requests.post(url, headers=headers, json=data)
        elif method.upper() == 'PUT':
            response = requests.put(url, headers=headers, json=data)
        elif method.upper() == 'DELETE':
            response = requests.delete(url, headers=headers)
        else:
            raise ValueError(f"Unsupported HTTP method: {method}")
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        return response.json() if response.content else None
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

if __name__ == "__main__":
    # Example API call - using JSONPlaceholder as a sample API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    result = call_rest_api(api_url)
    
    if result:
        print("API call successful!")
        print(f"Response: {json.dumps(result, indent=2)}")
        
        # Generate random filename and save this script to it
        random_filename = generate_random_filename()
        print(f"Saving this script to: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        # Write to the randomly named file
        with open(random_filename, 'w') as output_file:
            output_file.write(script_content)
        
        print(f"Script saved successfully as {random_filename}")
    else:
        print("API call failed!")