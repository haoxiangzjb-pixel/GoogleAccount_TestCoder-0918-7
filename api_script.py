#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API and save the response.
"""
import requests
import json
import random
import string

def call_rest_api(url):
    """
    Call a REST API and return the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()  # Return the JSON response
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def save_data_to_file(data, filename):
    """
    Save data to a file
    """
    try:
        with open(filename, 'w') as f:
            json.dump(data, f, indent=2)
        print(f"Data saved to {filename}")
    except IOError as e:
        print(f"Error writing to file: {e}")

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Making API request...")
    api_data = call_rest_api(api_url)
    
    if api_data:
        random_filename = generate_random_filename()
        save_data_to_file(api_data, random_filename)
        print(f"Script completed. Data saved to {random_filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()