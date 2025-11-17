import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image
    image_path = "test_image.jpg"  # Using the test image we created
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Generate a random filename for a Python script
    random_filename = generate_random_filename(".py")
    
    # Create a new Python script that contains OpenCV code to load and save the image
    script_content = f'''import cv2
import numpy as np

# Load the image
image = cv2.imread("{image_path}")

if image is not None:
    print("Image loaded successfully")
    # Note: Display functionality skipped in headless environments
    
    # Save the image to a file
    output_filename = "{random_filename.replace(".py", "_output.jpg")}"
    success = cv2.imwrite(output_filename, image)
    if success:
        print(f"Image saved as: {{output_filename}}")
    else:
        print("Failed to save image")
else:
    print("Could not load image")
'''
    
    # Write the script content to the randomly named Python file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as: {random_filename}")

if __name__ == "__main__":
    main()