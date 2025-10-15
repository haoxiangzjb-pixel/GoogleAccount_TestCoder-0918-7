#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
This script scrapes titles from a list of URLs and saves them to a file.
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
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    """
    Main function to demonstrate the web scraping functionality.
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a title
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
        print(f"Title: {title}\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving results to: {random_filename}")
    
    # Write the results to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("page_titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
    
    print(f"Successfully saved titles to {random_filename}")

if __name__ == "__main__":
    main()