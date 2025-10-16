from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def create_selenium_test():
    # Set up the webdriver (make sure you have the appropriate driver installed)
    driver = webdriver.Chrome()  # You may need to specify the path to your chromedriver
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # You can add more interactions here if needed
        print("Successfully opened Google")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    create_selenium_test()
