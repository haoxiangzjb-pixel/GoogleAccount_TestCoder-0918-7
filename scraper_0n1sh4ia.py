#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time
import random


def scrape_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    results = {}
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_title(url)
        if title:
            results[url] = title
            print(f"  Title: {title}")
        else:
            print(f"  Failed to scrape title")
        
        # Be respectful and add a small delay between requests
        if i < len(urls) - 1:
            time.sleep(random.uniform(0.5, 1.5))
    
    return results


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # A simple example page
        "https://httpbin.org/json"   # A JSON page (might not have a title)
    ]
    
    print("Starting web page title scraper...")
    print("=" * 50)
    
    # Scrape titles from the example URLs
    results = scrape_multiple_pages(urls)
    
    print("\n" + "=" * 50)
    print("Scraping complete!")
    print("Results:")
    
    for url, title in results.items():
        print(f"  {url} -> {title}")
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w") as f:
        for url, title in results.items():
            f.write(f"{url} -> {title}\n")
    
    print("\nResults saved to 'scraped_titles.txt'")


if __name__ == "__main__":
    main()