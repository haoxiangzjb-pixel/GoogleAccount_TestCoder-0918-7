import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

def create_model():
    """
    Creates a Keras model with one dense layer.
    """
    # Using the functional API to create a model with one dense layer
    inputs = keras.Input(shape=(10,))  # Input layer with 10 features
    outputs = layers.Dense(5, activation='relu')(inputs)  # One dense layer with 5 neurons
    model = keras.Model(inputs=inputs, outputs=outputs)
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='sparse_categorical_crossentropy',
        metrics=['accuracy']
    )
    
    return model

# Example usage:
# model = create_model()
# model.summary()

print("Keras model with one dense layer defined successfully!")