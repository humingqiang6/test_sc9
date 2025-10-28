import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons
])

# Compile the model
model.compile(optimizer='adam',
              loss='mse',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example: Create some dummy data to test the model
x_train = np.random.random((100, 5))  # 100 samples, 5 features each
y_train = np.random.random((100, 10))  # 100 samples, 10 outputs each

# Train the model for a few epochs
model.fit(x_train, y_train, epochs=3, verbose=1)

# Save the model
model.save('simple_keras_model.h5')

print("Model created, trained, and saved successfully!")