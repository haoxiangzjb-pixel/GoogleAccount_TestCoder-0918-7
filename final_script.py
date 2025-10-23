import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save the script with a random name.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment first
    import os
    if os.environ.get('DISPLAY') is None:
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image, but handle the case where display is not available
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            
            # Wait for a key press and then close the window
            print("Press any key on the image window to close it...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image window closed.")
        except Exception as e:
            print(f"Could not display image (likely running in headless environment): {e}")
            print("Continuing with saving the script...")
    
    # Generate a random filename for the Python script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Content of the script to save
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save the script with a random name.
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment first
    import os
    if os.environ.get('DISPLAY') is None:
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image, but handle the case where display is not available
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            
            # Wait for a key press and then close the window
            print("Press any key on the image window to close it...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image window closed.")
        except Exception as e:
            print(f"Could not display image (likely running in headless environment): {e}")
            print("Continuing with saving the script...")
    
    # Generate a random filename for the Python script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    print(f"Script saved to randomly named file: {random_name}")

# Example usage
if __name__ == "__main__":
    load_and_display_image("test_image.jpg")
'''
    
    # Write the script to the randomly named file
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_name}")

# Example usage
if __name__ == "__main__":
    load_and_display_image("test_image.jpg")