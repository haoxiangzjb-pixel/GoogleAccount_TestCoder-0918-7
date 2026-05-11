from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

def test_open_google():
    # Set up Chrome options (headless mode for CI/CD compatibility)
    chrome_options = Options()
    chrome_options.add_argument("--headless")
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")

    # Initialize the WebDriver
    driver = webdriver.Chrome(options=chrome_options)

    try:
        # Open Google
        driver.get("https://www.google.com")

        # Wait for the page to load and verify the title
        wait = WebDriverWait(driver, 10)
        wait.until(EC.title_contains("Google"))

        # Assert the title is correct
        assert "Google" in driver.title, f"Expected 'Google' in title, got: {driver.title}"

        print(f"Successfully opened Google. Page title: {driver.title}")

    except Exception as e:
        print(f"Test failed: {e}")
        raise
    finally:
        # Quit the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
