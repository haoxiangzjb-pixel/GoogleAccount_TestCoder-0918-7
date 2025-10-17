import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_display_save_image(image_path="sample_image.jpg"):
    """Load an image, display it (if GUI is available), and save this script with a random name."""
    # Load an image (using a placeholder - in a real scenario you'd have an image file)
    image = cv2.imread(image_path)
    
    if image is None:
        # Create a sample image if the file doesn't exist
        print(f"Image file '{image_path}' not found. Creating a sample image.")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue background
        
        # Draw some text on the image
        cv2.putText(image, "Sample Image", (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment
    import os
    display_env = os.environ.get('DISPLAY')
    headless = not display_env
    
    if not headless:
        # Try to display the image if we're not in a headless environment
        try:
            # Display the image
            cv2.imshow('Image', image)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully.")
        except cv2.error as e:
            print(f"Could not display image due to GUI error: {e}")
            print("Continuing without displaying image...")
    else:
        print("Running in headless environment, skipping image display...")
        print("Image loaded/created successfully but not displayed.")
    
    # Generate a random filename for this script
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_script_name}")
    
    return random_script_name

if __name__ == "__main__":
    # You can specify an image path or use the default behavior
    load_display_save_image()