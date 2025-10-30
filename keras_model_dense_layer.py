import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential()
model.add(layers.Dense(10, activation='relu', input_shape=(5,)))

# Build the model by calling it with some dummy input
import numpy as np
dummy_input = np.random.random((1, 5))
output = model(dummy_input)

# Display model summary
model.summary()

# Save the model in SavedModel format
model.save('simple_dense_model')

print("Model created and saved successfully!")