#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        # Be respectful and add a small delay between requests
        time.sleep(1)
    return results

if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1:
        # If URLs are provided as command line arguments
        urls = sys.argv[1:]
    else:
        # Default example URLs
        urls = [
            "https://httpbin.org/html",
            "https://example.com",
            "https://httpbin.org",
        ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(urls)
    
    print("\nResults:")
    print("-" * 50)
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)