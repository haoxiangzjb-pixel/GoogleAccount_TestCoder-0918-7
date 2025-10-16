import cv2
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
