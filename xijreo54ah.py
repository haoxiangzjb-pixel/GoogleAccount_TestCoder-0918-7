import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - in a real scenario, you'd have an image file)
    # For demonstration, we'll create a simple synthetic image if no image exists
    image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(image_path):
        print("Sample image not found, creating a synthetic one...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'SAMPLE', (90, 170), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
        cv2.imwrite(image_path, sample_img)
        print(f"Created sample image: {image_path}")
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Check if running in a headless environment
    if os.getenv('DISPLAY') is None:
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image, but handle headless environments
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to close the window and continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the window
        except cv2.error as e:
            print(f"Could not display image in this environment: {e}")
            print("Skipping image display...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()