import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.0 + noise
true_weight = 2.5
true_bias = 1.0
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weight * X + true_bias + noise

print(f"Generated {num_samples} samples for linear regression")
print(f"True weight: {true_weight}, True bias: {true_bias}")

# Create the model using Keras Sequential API with proper input layer
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(units=1, name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("\nModel architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=20,  # Reduced epochs for faster execution
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
learned_weight, learned_bias = model.get_weights()
print(f"\nLearned weight: {learned_weight[0][0]:.3f}")
print(f"Learned bias: {learned_bias[0]:.3f}")
print(f"True weight: {true_weight}, True bias: {true_bias}")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.4f}")
print(f"Final MAE: {mae:.4f}")

# Make predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 actual values: {y[:5].flatten()}")
print(f"First 5 predicted values: {predictions.flatten().round(3)}")

print("\nLinear regression model successfully built and trained!")