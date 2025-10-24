from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

# Initialize the Chrome driver with automatic driver management
driver = webdriver.Chrome(service=Service(ChromeDriverManager().install()))

try:
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait for a few seconds to see the page
    time.sleep(3)
    
    # Optional: Perform some action like searching
    # search_box = driver.find_element(By.NAME, 'q')
    # search_box.send_keys('Selenium test')
    # search_box.submit()
    
    print('Successfully opened Google')
    
finally:
    # Close the browser
    driver.quit()
