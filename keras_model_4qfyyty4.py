import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))
])

# Print model summary
model.summary()

# Example of using the model
import numpy as np
sample_input = np.random.random((1, 5))
prediction = model.predict(sample_input)
print('Sample prediction:', prediction)
