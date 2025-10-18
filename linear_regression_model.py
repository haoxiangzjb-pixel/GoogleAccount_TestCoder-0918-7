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
    # Create a random name with letters and numbers
    import string
    letters_and_digits = string.ascii_letters + string.digits
    random_name = ''.join(random.choice(letters_and_digits) for i in range(10))
    return f"linear_regression_{random_name}.py"

# Generate some sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.0 + noise
y = 2.5 * X + 1.0 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"True weight: 2.5000, True bias: 1.0000")

# Generate predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 predictions vs actuals:")
for i in range(5):
    print(f"X: {X[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y[i][0]:.3f}")

# Save the model (not the script) to a file
model.save('linear_regression_model.h5')
print("\nModel saved as 'linear_regression_model.h5'")

# Generate and save this script with a random name
random_script_name = generate_random_filename()
with open(random_script_name, 'w') as f:
    f.write('''import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate some sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.0 + noise
y = 2.5 * X + 1.0 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"True weight: 2.5000, True bias: 1.0000")

# Generate predictions
predictions = model.predict(X[:5])
print(f"\\nFirst 5 predictions vs actuals:")
for i in range(5):
    print(f"X: {X[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y[i][0]:.3f}")

# Save the model (not the script) to a file
model.save('linear_regression_model.h5')
print("\\nModel saved as 'linear_regression_model.h5'")
''')

print(f"\\nTensorFlow linear regression script saved with random name: {random_script_name}")