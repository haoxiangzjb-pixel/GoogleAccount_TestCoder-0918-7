import tensorflow as tf
import numpy as np
import random
import string

# Generate a random filename
letters_and_digits = string.ascii_letters + string.digits
random_name = ''.join(random.choice(letters_and_digits) for i in range(10))
random_script_name = f"linear_regression_{random_name}.py"

# Write the TensorFlow script content to the randomly named file
script_content = '''import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
np.random.seed(42)
tf.random.set_seed(42)

# Generate some sample data for linear regression
X = np.random.randn(20, 1).astype(np.float32)  # Small dataset for quick training
# True parameters: y = 2.5 * x + 1.0 + noise
y = 2.5 * X + 1.0 + 0.1 * np.random.randn(20, 1).astype(np.float32)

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

# Train the model for just 5 epochs
history = model.fit(X, y, epochs=5, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")
print(f"True weight: 2.5000, True bias: 1.0000")

# Generate predictions
predictions = model.predict(X[:3])
for i in range(3):
    print(f"X: {X[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y[i][0]:.3f}")

# Save the model
model.save('linear_regression_model.h5')
'''

with open(random_script_name, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script saved with random name: {random_script_name}")

# Now run the generated script
exec(open(random_script_name).read())