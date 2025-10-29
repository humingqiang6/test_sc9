import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate sample data
    X = np.random.randn(100, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise
    
    # Create the model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=50, verbose=0)
    
    # Evaluate the model
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"\nFinal Loss: {loss:.4f}")
    print(f"Mean Absolute Error: {mae:.4f}")
    
    # Make a prediction
    sample_input = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_input, verbose=0)
    print(f"\nPrediction for input [1.0]: {prediction[0][0]:.4f}")
    
    return model, X, y

if __name__ == "__main__":
    print("Building a simple linear regression model with TensorFlow...")
    model, X, y = create_linear_regression_model()
    
    # Save the model
    model.save('linear_regression_trained_model.h5')
    print("\nModel saved as 'linear_regression_trained_model.h5'")