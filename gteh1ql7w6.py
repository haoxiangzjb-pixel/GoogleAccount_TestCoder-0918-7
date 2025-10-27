import cv2
import numpy as np

# This is a simple OpenCV script that creates and processes an image
sample_image = np.zeros((200, 200, 3), dtype=np.uint8)
sample_image[:] = [100, 150, 200]  # Light blue background

# Draw a rectangle
cv2.rectangle(sample_image, (50, 50), (150, 150), (0, 255, 0), 2)

print("Simple OpenCV image processing completed.")
