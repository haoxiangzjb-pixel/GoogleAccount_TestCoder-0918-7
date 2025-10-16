import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"image_script_{timestamp}_{random_string}.py"

def main():
    # Now create the Python script that does OpenCV operations
    script_content = '''import cv2
import numpy as np

# Load an image (for this example, we'll create a sample image)
# To load an actual image, replace this with: img = cv2.imread('path_to_your_image.jpg')
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 50]  # Blue color background
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle

# Display the image (only if running in an environment with GUI support)
try:
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
except cv2.error:
    print("Could not display image (GUI not available)")

# Save the image
cv2.imwrite('processed_image.jpg', img)
print("Image saved as processed_image.jpg")
'''
    
    # Generate random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as {random_filename}")

if __name__ == "__main__":
    main()