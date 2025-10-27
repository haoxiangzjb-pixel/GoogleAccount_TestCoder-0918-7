import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Demo', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image created successfully.")
    
    # Instead of displaying the image (which causes issues in headless environments),
    # we'll just save it temporarily and then remove it
    temp_filename = "temp_image.jpg"
    cv2.imwrite(temp_filename, sample_image)
    print(f"Temporary image saved as: {temp_filename}")
    
    # Read the image back to simulate loading
    loaded_image = cv2.imread(temp_filename)
    if loaded_image is not None:
        print("Image loaded successfully.")
        # Clean up the temporary image file
        os.remove(temp_filename)
        print("Temporary image file removed.")
    else:
        print("Failed to load image.")
    
    # Content for the randomly named Python file
    script_content = '''import cv2
import numpy as np

# This is a simple OpenCV script that creates and processes an image
sample_image = np.zeros((200, 200, 3), dtype=np.uint8)
sample_image[:] = [100, 150, 200]  # Light blue background

# Draw a rectangle
cv2.rectangle(sample_image, (50, 50), (150, 150), (0, 255, 0), 2)

print("Simple OpenCV image processing completed.")
'''
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename('.py')
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"New Python script saved as: {random_script_name}")

if __name__ == "__main__":
    main()