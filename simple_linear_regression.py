import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
def generate_random_filename():
    # Create a random string for the filename
    chars = string.ascii_lowercase + string.ascii_uppercase + string.digits
    filename = ''.join(random.choice(chars) for _ in range(10)) + '.py'
    return filename

# Create the linear regression model code as a string
model_code = '''import tensorflow as tf
import numpy as np

# Define a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

print("Simple linear regression model created successfully!")
print("Model summary:")
model.summary()

# Example of how to use the model:
# X_sample = np.array([[0.5], [0.8]], dtype=np.float32)
# predictions = model.predict(X_sample)
# print("Sample predictions:", predictions)
'''

# Generate a random filename
random_filename = generate_random_filename()

# Save the model code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"TensorFlow script saved to: {random_filename}")