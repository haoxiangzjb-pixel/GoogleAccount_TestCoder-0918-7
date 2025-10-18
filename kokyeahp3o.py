import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image (using a placeholder - in a real scenario you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple image if no image exists
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'TEST IMAGE', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 0), 2)
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Load the image
    image = cv2.imread(test_image_path)
    
    if image is None:
        print(f"Error: Could not load image from {test_image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Show basic image info instead of displaying (to avoid GUI issues in headless environments)
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename and save this script with that name
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")

if __name__ == "__main__":
    main()