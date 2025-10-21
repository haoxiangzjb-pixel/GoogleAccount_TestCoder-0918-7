import random
import string
import os
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_vba_with_random_name():
    """Copy the existing VBA file with a random name"""
    source_file = "/workspace/format_excel_macro.vba"
    
    if not os.path.exists(source_file):
        print("Source VBA file does not exist!")
        return
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Copy the file with the new random name
    shutil.copy2(source_file, random_filepath)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_vba_with_random_name()