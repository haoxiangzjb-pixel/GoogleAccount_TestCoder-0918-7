import keras
from keras import Sequential, layers

# Create a Keras model with one dense layer
model = Sequential()
model.add(layers.Dense(units=64, activation='relu', input_shape=(100,)))

# Compile the model (optional but recommended)
model.compile(optimizer='adam', loss='mse')

# Print model summary
model.summary()
