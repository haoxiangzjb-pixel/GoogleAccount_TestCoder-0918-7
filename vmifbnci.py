from keras import Sequential
from keras.layers import Dense

# Create a Keras model with one dense layer
model = Sequential([
    Dense(units=64, activation='relu', input_shape=(100,))
])

# Compile the model
model.compile(optimizer='adam', loss='mse')

# Display model summary
model.summary()
