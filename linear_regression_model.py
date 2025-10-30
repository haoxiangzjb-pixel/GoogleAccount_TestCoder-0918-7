import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

# Generate sample data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.3 + noise
true_weight = 2.5
true_bias = 1.3
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weight * X + true_bias + noise

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
learned_weight, learned_bias = model.layers[0].get_weights()
print(f"\nTrue parameters: weight = {true_weight}, bias = {true_bias}")
print(f"Learned parameters: weight = {learned_weight[0][0]:.3f}, bias = {learned_bias[0]:.3f}")

# Make predictions on new data
test_X = np.array([[0.0], [1.0], [-1.0], [2.0]], dtype=np.float32)
predictions = model.predict(test_X)
print(f"\nTest predictions:")
for i in range(len(test_X)):
    print(f"Input: {test_X[i][0]:.1f}, Predicted: {predictions[i][0]:.3f}")

# Save the model
model.save('linear_regression_trained_model')
print("\nModel saved successfully!")