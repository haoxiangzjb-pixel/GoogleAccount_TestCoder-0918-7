import tensorflow as tf
import numpy as np
import random

# Set random seeds for reproducibility
np.random.seed(42)
tf.random.set_seed(42)
random.seed(42)

print("Building a simple linear regression model with TensorFlow...")

# Generate synthetic data for linear regression: y = 3*x + 2 + noise
num_samples = 100
X = np.random.randn(num_samples, 1).astype(np.float32)
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = 3 * X + 2 + noise

# Create a simple linear regression model using Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with optimizer, loss function, and metrics
model.compile(
    optimizer=tf.keras.optimizers.Adam(learning_rate=0.01),
    loss='mean_squared_error',
    metrics=['mean_absolute_error']
)

# Display model architecture
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.4f}")
print(f"Bias: {bias[0]:.4f}")
print(f"True parameters: Weight=3.0000, Bias=2.0000")

# Test the model on a few samples
print(f"\nTesting the model on 5 samples:")
predictions = model.predict(X[:5])
for i in range(5):
    print(f"X: {X[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y[i][0]:.3f}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal model performance:")
print(f"Mean Squared Error: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

print("\nModel built successfully!")