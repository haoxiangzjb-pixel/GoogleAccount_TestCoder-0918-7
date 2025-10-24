import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code as a string"""
    test_code = '''from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
import geckodriver_autoinstaller
import time

# Install geckodriver if not already installed
geckodriver_autoinstaller.install()

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode (no GUI)

# Initialize the Firefox driver
driver = webdriver.Firefox(options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    print("Successfully opened Google!")
    print(f"Page title: {driver.title}")
    
    # Optional: You can perform additional actions here
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_code

def main():
    # Generate a random filename
    filename = generate_random_filename()
    
    # Create the Selenium test code
    test_code = create_selenium_test()
    
    # Write the test code to the randomly named file
    with open(filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {filename}")
    
    # Execute the test
    print("Running the Selenium test...")
    exec(test_code)

if __name__ == "__main__":
    main()