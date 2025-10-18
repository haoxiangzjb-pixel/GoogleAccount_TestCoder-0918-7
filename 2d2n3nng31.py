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
    titles = []
    
    for url in urls:
        try:
            # Send GET request to the URL
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            titles.append((url, title))
            print(f"Scraped title from {url}: {title}")
            
        except Exception as e:
            print(f"Error scraping {url}: {str(e)}")
            titles.append((url, f"Error: {str(e)}"))
    
    return titles

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Test page with JSON
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for url, title in results:
        print(f"{url} -> {title}")
    
    # Generate a random filename for demonstration
    random_filename = generate_random_filename()
    print(f"\nRandom filename would be: {random_filename}")