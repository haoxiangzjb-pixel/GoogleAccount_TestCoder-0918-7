import cv2
import numpy as np

# Load the image
image = cv2.imread("test_image.jpg")

if image is not None:
    print("Image loaded successfully")
    # Note: Display functionality skipped in headless environments
    
    # Save the image to a file
    output_filename = "KVtrSexkqz_output.jpg"
    success = cv2.imwrite(output_filename, image)
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Failed to save image")
else:
    print("Could not load image")
