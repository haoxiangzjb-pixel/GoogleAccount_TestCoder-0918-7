import tensorflow as tf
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
