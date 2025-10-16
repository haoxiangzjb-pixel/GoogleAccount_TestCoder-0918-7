# Generated API script
import requests

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        print("API Response:")
        print(response.json())
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print("Error making API request: " + str(e))
        return None

if __name__ == "__main__":
    call_rest_api()
