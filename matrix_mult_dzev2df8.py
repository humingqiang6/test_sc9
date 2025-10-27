import numpy as np

def perform_matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Example")
    print("=" * 40)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A (2x3):")
    print(matrix_a)
    print("\nMatrix B (3x2):")
    print(matrix_b)
    
    # Perform matrix multiplication using np.dot()
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A × B (2x2):")
    print(result)
    
    # Another example with square matrices
    print("\n" + "=" * 40)
    print("Square Matrix Example:")
    
    matrix_c = np.random.randint(1, 10, size=(3, 3))
    matrix_d = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix C (3x3):")
    print(matrix_c)
    print("\nMatrix D (3x3):")
    print(matrix_d)
    
    result2 = matrix_c @ matrix_d  # Using @ operator for matrix multiplication
    print("\nResult of C × D (3x3):")
    print(result2)
    
    # Verify dimensions are compatible
    try:
        rows_a, cols_a = matrix_a.shape
        rows_b, cols_b = matrix_b.shape
        
        if cols_a == rows_b:
            print(f"\n✓ Matrix multiplication is valid: ({rows_a}x{cols_a}) × ({rows_b}x{cols_b})")
        else:
            print(f"\n✗ Matrix multiplication is invalid: ({rows_a}x{cols_a}) × ({rows_b}x{cols_b})")
    except ValueError as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    perform_matrix_multiplication()