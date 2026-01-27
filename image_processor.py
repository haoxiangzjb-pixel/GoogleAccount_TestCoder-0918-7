import cv2
import random
import string

def generate_random_filename(length=8):
    """Generate a random filename with given length."""
    letters = string.ascii_lowercase + string.digits
    return ''.join(random.choice(letters) for _ in range(length))

# Load an image (replace 'input_image.jpg' with your actual image path)
image_path = 'input_image.jpg'
img = cv2.imread(image_path)

if img is None:
    print(f"Error: Could not load image from {image_path}")
    print("Please make sure the image file exists.")
else:
    # Display the image
    cv2.imshow('Original Image', img)
    
    # Generate a random filename for the output .py file
    random_name = generate_random_filename()
    output_file = f"{random_name}.py"
    
    # Create a Python script that reproduces the image loading and display
    script_content = f'''import cv2

# Load and display the image
img = cv2.imread('{image_path}')
cv2.imshow('Loaded Image', img)
cv2.waitKey(0)
cv2.destroyAllWindows()
'''
    
    # Save the script to a randomly named .py file
    with open(output_file, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {output_file}")
    print("Press any key to close the image window...")
    
    # Wait for a key press and close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()

print("Done!")