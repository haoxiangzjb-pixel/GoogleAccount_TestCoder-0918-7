from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"test_google_{random_string}.py"

# Set up Chrome options (optional, for headless mode)
chrome_options = Options()
# chrome_options.add_argument("--headless")  # Uncomment this line to run in headless mode

# Initialize the Chrome driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    # You can add more interactions here if needed
    # For example, find the search box:
    # search_box = driver.find_element(By.NAME, "q")
    
finally:
    # Close the browser
    driver.quit()