import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
import random
import string
import os


class GoogleTest(unittest.TestCase):
    def setUp(self):
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Initialize the Chrome driver
        self.driver = webdriver.Chrome(options=chrome_options)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        # Navigate to Google
        self.driver.get("https://www.google.com")
        
        # Verify that the page title contains "Google"
        self.assertIn("Google", self.driver.title)
        
        print("Successfully opened Google and verified the page title.")

    def tearDown(self):
        # Close the browser
        self.driver.quit()


def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


if __name__ == "__main__":
    # Create a new file with a random name
    random_filename = generate_random_filename()
    
    # Copy this script to the randomly named file
    with open(__file__, 'r') as original_file:
        content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(content)
    
    print(f"Test saved to randomly named file: {random_filename}")
    
    # Run the test
    unittest.main()