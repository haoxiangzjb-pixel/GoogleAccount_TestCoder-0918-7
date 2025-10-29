import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.jpg"

def main():
    # Generate a random filename for the output image
    output_filename = generate_random_filename()
    
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a colorful test image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red
    
    # Add some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), 3)
    cv2.putText(sample_image, 'OpenCV Test', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print(f"Created sample image...")
    
    # Check if we're in a headless environment (no display available)
    # by checking if DISPLAY environment variable exists
    if os.environ.get('DISPLAY'):
        # There's a display available
        print("Display is available, showing image...")
        try:
            cv2.imshow('Sample Image', sample_image)
            print("Press any key on the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Proceeding with saving...")
    else:
        print("No display available (headless environment), skipping image display...")
    
    # Save the image with the random filename regardless of display availability
    cv2.imwrite(output_filename, sample_image)
    print(f"Image saved as: {output_filename}")
    
    # Optionally, try to load and display an existing image if provided as an argument
    if len(sys.argv) > 1:
        input_image_path = sys.argv[1]
        if os.path.exists(input_image_path):
            print(f"Loading image from: {input_image_path}")
            loaded_image = cv2.imread(input_image_path)
            
            if loaded_image is not None:
                if os.environ.get('DISPLAY'):
                    try:
                        cv2.imshow('Loaded Image', loaded_image)
                        print("Press any key on the image window to continue...")
                        cv2.waitKey(0)
                        cv2.destroyAllWindows()
                    except cv2.error as e:
                        print(f"Could not display loaded image: {e}")
                else:
                    print("No display available for loaded image, skipping display...")
                
                # Save the loaded image with a random name
                random_loaded_name = generate_random_filename()
                cv2.imwrite(random_loaded_name, loaded_image)
                print(f"Loaded image saved as: {random_loaded_name}")
            else:
                print(f"Could not load image from {input_image_path}")
        else:
            print(f"File {input_image_path} does not exist. Using sample image instead.")

if __name__ == "__main__":
    main()