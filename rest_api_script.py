#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file with a random name.
"""

import requests
import json
import uuid
import os

def fetch_api_data(url):
    """
    Fetch data from the specified API URL
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_to_random_file(data, extension=".json"):
    """
    Save the provided data to a file with a random name
    """
    random_filename = str(uuid.uuid4()) + extension
    with open(random_filename, 'w') as file:
        json.dump(data, file, indent=2)
    print(f"Data saved to: {random_filename}")
    return random_filename

def main():
    # Example API - you can replace this with any REST API endpoint
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Fetching data from: {api_url}")
    data = fetch_api_data(api_url)
    
    if data:
        print("Data fetched successfully!")
        print("Sample data:", json.dumps(data, indent=2)[:200] + "..." if len(json.dumps(data)) > 200 else json.dumps(data, indent=2))
        
        # Save the response data to a random-named file
        save_to_random_file(data)
    else:
        print("Failed to fetch data from the API")

if __name__ == "__main__":
    main()