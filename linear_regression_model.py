import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random filename
def generate_random_filename():
    # Create a random string for the filename
    chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    filename = ''.join(random.choice(chars) for _ in range(10)) + '.py'
    return filename

# Generate some sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)  # 100 samples, 1 feature
y = 2.5 * X + 1.0 + np.random.randn(100, 1).astype(np.float32) * 0.1  # y = 2.5x + 1 + noise

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Create the linear regression model code as a string
model_code = '''import tensorflow as tf
import numpy as np

# Define a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Example of how to use the model:
# X_sample = np.array([[0.5], [0.8]], dtype=np.float32)
# predictions = model.predict(X_sample)
# print("Predictions:", predictions)
'''

# Generate a random filename
random_filename = generate_random_filename()

# Save the model code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"TensorFlow script saved to: {random_filename}")
print("\\nModel summary:")
model.summary()