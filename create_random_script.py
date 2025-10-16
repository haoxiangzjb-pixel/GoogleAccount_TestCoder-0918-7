import os
import tempfile
import random
import string

# Read the API script content
with open('api_script_template.py', 'r') as f:
    script_content = f.read()

# Generate a random filename with .py extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filename = os.path.join('/workspace', random_name)

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"API script saved to randomly named file: {random_filename}")