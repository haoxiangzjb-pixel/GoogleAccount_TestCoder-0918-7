from selenium import webdriver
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
