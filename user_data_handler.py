import json
import random
import string
from typing import Dict, Any


def save_user_data(user_data: Dict[str, Any], base_filename: str = "user_data") -> str:
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_data (Dict[str, Any]): Dictionary containing user information
        base_filename (str): Base name for the file (default: "user_data")
        
    Returns:
        str: The name of the file where data was saved
    """
    # Add a timestamp or random identifier to the user data
    import time
    user_data['timestamp'] = time.time()
    user_data['id'] = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    filename = f"{base_filename}_{random_suffix}.json"
    
    # Save the manipulated dictionary to the file
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, indent=2, ensure_ascii=False)
    
    return filename


def load_user_data(filename: str) -> Dict[str, Any]:
    """
    Loads user data from a JSON file.
    
    Args:
        filename (str): Name of the file to load data from
        
    Returns:
        Dict[str, Any]: Dictionary containing the user data
    """
    with open(filename, 'r', encoding='utf-8') as file:
        return json.load(file)


# Example usage
if __name__ == "__main__":
    # Sample user data
    user_info = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save the user data to a file with random name
    saved_filename = save_user_data(user_info)
    print(f"User data saved to: {saved_filename}")
    
    # Load the data back to verify
    loaded_data = load_user_data(saved_filename)
    print("Loaded data:", loaded_data)