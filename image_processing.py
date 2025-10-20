import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(8))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - in a real scenario, you'd have an image file)
    # For demonstration, I'll create a simple colored image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 0, 0]  # Blue image
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the original image with a regular name first
    cv2.imwrite("original_image.jpg", img)
    
    # Generate random filename for the Python script and save the code to it
    random_py_filename = generate_random_filename()
    
    # Write the Python script to the randomly named .py file
    python_code = '''import cv2
import numpy as np

# Load and display the image (in a non-GUI environment, we'll just load and print info)
img = cv2.imread("original_image.jpg")
if img is not None:
    print(f"Image loaded successfully with shape: {img.shape}")
else:
    print("Could not load image")
'''
    
    with open(random_py_filename, 'w') as f:
        f.write(python_code)
    
    print(f"Original image saved as: original_image.jpg")
    print(f"Python script saved as: {random_py_filename}")

if __name__ == "__main__":
    main()