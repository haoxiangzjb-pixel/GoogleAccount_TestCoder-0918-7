#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_titles(url):
    """
    Scrape page titles from a given URL.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send a GET request to the URL
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content using BeautifulSoup
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find all title tags
        titles = []
        title_tag = soup.find('title')
        if title_tag:
            titles.append(title_tag.get_text().strip())
        
        # Find other heading tags (h1, h2, h3, etc.)
        for i in range(1, 7):
            heading_tags = soup.find_all(f'h{i}')
            for tag in heading_tags:
                title_text = tag.get_text().strip()
                if title_text and title_text not in titles:
                    titles.append(title_text)
        
        return titles
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []


def main():
    # Example URL to scrape (you can change this)
    url = "https://httpbin.org/html"  # A test page that returns HTML
    
    print(f"Scraping page titles from: {url}")
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"\nFound {len(titles)} title(s):")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or an error occurred.")
    
    # You can also save the titles to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        for title in titles:
            f.write(title + "\n")
    print("\nTitles saved to 'scraped_titles.txt'")


if __name__ == "__main__":
    main()