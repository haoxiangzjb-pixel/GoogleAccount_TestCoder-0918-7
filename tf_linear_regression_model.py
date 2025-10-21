import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Evaluate the model
test_loss = model.evaluate(X, y, verbose=0)
print(f"Test loss: {test_loss:.4f}")

# Make a prediction
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input, verbose=0)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")

# Save the model weights (not the script itself, as that would be redundant)
model.save_weights('linear_regression_model.h5')
print("Model weights saved to 'linear_regression_model.h5'")