import numpy as np

def perform_matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("=" * 35)
    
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
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B (2x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A is {matrix_a.shape}, B is {matrix_b.shape}, Result is {result.shape}")
    
    # Additional example with random matrices
    print("\n" + "="*35)
    print("Random Matrix Example:")
    
    # Create random matrices of different sizes
    rand_matrix_1 = np.random.rand(3, 4)
    rand_matrix_2 = np.random.rand(4, 2)
    
    rand_result = np.dot(rand_matrix_1, rand_matrix_2)
    
    print(f"Random Matrix 1 (3x4):\n{rand_matrix_1}")
    print(f"\nRandom Matrix 2 (4x2):\n{rand_matrix_2}")
    print(f"\nResult of multiplication (3x2):\n{rand_result}")

if __name__ == "__main__":
    perform_matrix_multiplication()