#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs provided in a list.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Make request to the URL
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.text, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Error parsing {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): File extension to use
    
    Returns:
        str: Random filename
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_chars}{extension}"


def main():
    # Example list of URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for url, title in titles:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    with open("scraped_results.txt", "w", encoding="utf-8") as f:
        for url, title in titles:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"\nResults saved to scraped_results.txt")
    
    # Generate and display a random filename as requested
    random_filename = generate_random_filename(".py")
    print(f"Random filename: {random_filename}")


if __name__ == "__main__":
    main()