import cv2
import numpy as np

# Create a simple test image
image = np.zeros((300, 300, 3), dtype=np.uint8)
# Draw a rectangle
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
# Draw some text
cv2.putText(image, 'Test Image', (80, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the test image
cv2.imwrite('test_image.jpg', image)
print("Test image created: test_image.jpg")