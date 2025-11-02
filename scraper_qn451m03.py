#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time


def scrape_page_titles(urls):
    """
    Scrape titles from a list of URLs
    
    Args:
        urls: A list of URLs to scrape titles from
    
    Returns:
        A list of tuples containing (URL, Title)
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            print(f"Scraping: {url}")
            
            # Make request with headers to avoid blocking
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            titles.append((url, title))
            
            # Be respectful - add a small delay
            time.sleep(1)
            
        except requests.exceptions.RequestException as e:
            print(f"Error scraping {url}: {str(e)}")
            titles.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {str(e)}")
            titles.append((url, f"Error: {str(e)}"))
    
    return titles


def save_titles_to_file(titles, filename="page_titles.txt"):
    """
    Save the scraped titles to a text file
    
    Args:
        titles: A list of tuples containing (URL, Title)
        filename: The name of the file to save to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Web Page Titles Scraped\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in titles:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Titles saved to {filename}")


def main():
    # Example URLs to scrape - you can modify this list
    urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Starting web page title scraper...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped Titles:")
    print("=" * 50)
    for url, title in titles:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    save_titles_to_file(titles, "scraped_titles.txt")
    
    print("\nScraping completed!")


if __name__ == "__main__":
    main()