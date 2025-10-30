import os
import random
import string
import shutil

def generate_random_vba_file():
    # Read the content of the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    random_file_path = f'/workspace/{random_name}'
    
    # Write the VBA content to the randomly named file
    with open(random_file_path, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    generate_random_vba_file()