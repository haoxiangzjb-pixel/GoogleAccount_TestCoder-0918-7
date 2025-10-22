#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script demonstrates web scraping techniques with BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"


def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: A random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def main():
    """
    Main function to demonstrate the title scraping functionality.
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",
        "https://httpbin.org/json"  # This won't have a title tag but will test error handling
    ]
    
    print("Scraping page titles from example URLs:\n")
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}\n")
    
    # Generate a random filename and save this script to it
    random_filename = generate_random_filename()
    print(f"Saving this script to a randomly named file: {random_filename}")
    
    # Read the current script and write it to the random filename
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script successfully saved to {random_filename}")


if __name__ == "__main__":
    main()