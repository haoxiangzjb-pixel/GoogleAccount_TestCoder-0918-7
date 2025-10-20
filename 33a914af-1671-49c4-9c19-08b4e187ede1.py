#!/usr/bin/env python3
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
