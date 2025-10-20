import cv2
import numpy as np

# Load and display the image (in a non-GUI environment, we'll just load and print info)
img = cv2.imread("original_image.jpg")
if img is not None:
    print(f"Image loaded successfully with shape: {img.shape}")
else:
    print("Could not load image")
