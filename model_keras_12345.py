import keras
from keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Input shape of 5
    layers.Dense(10, activation='relu')  # 10 neurons in the dense layer
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='mse',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")