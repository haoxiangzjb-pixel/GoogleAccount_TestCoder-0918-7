import cv2
import numpy as np
import random
import string

# Load an image from file
image = cv2.imread('sample_image.jpg')

# Check if image is loaded successfully
if image is None:
    print("Error: Could not load image.")
else:
    # Check if we're in a headless environment by checking for display
    import os
    display = os.environ.get('DISPLAY')
    if display:
        # Display the image in a window
        cv2.imshow('Loaded Image', image)
        
        # Wait for a key press and close the window
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment, skipping image display...")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, image)
    
    print(f"Image saved as: {random_filename}")