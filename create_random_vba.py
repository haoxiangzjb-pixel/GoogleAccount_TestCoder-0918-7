import os
import random
import string
import shutil

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the specified extension."""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Source file containing the VBA macro
    source_file = "format_excel_macro.bas"
    
    # Generate a random filename with .vba extension
    random_filename = generate_random_filename(".vba")
    
    # Full path for the destination file
    dest_file = os.path.join("/workspace", random_filename)
    
    # Copy the source file to the destination with the random name
    shutil.copy2(source_file, dest_file)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()