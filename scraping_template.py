import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}.py"

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page
        'https://example.com',
        'https://httpbin.org/robots.txt'  # This won't have a title
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for item in titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}\n")
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Saving results to: {random_filename}")
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import requests
from bs4 import BeautifulSoup

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

# Example usage
if __name__ == "__main__":
    urls = ['https://example.com', 'https://httpbin.org/html']
    results = scrape_page_titles(urls)
    for result in results:
        print(f"URL: {result['url']}, Title: {result['title']}")
''')
    
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()