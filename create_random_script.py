import subprocess
import random
import string
import os

def run_and_save_script():
    """
    Function to run the REST API script and save it to a randomly named .py file
    """
    # Generate a random filename with 10 random characters
    random_filename = "random_script_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    
    # Read the content of the original script
    with open('/workspace/rest_api_script.py', 'r') as original_file:
        script_content = original_file.read()
    
    # Write the content to the new randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script copied to randomly named file: {random_filename}")
    
    # Optionally run the original script to demonstrate the API call
    print("\nRunning the original script to demonstrate the API call:")
    result = subprocess.run(['python', '/workspace/rest_api_script.py'], 
                           capture_output=True, text=True)
    print(result.stdout)
    if result.stderr:
        print("Errors:", result.stderr)

if __name__ == "__main__":
    run_and_save_script()