import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def main():
    # Load an image (you can replace 'input_image.jpg' with your image path)
    # For demonstration, we'll create a simple image if no input is provided
    image_path = 'sample_image.jpg'
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(image_path):
        print("Sample image not found, creating one...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 100]  # Blue color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
        cv2.imwrite(image_path, sample_img)
        img = sample_img
        print(f"Created sample image: {image_path}")
    else:
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return

    # Display the image
    cv2.imshow('Image Display', img)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    main()