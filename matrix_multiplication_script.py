import numpy as np

def perform_matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication with NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print(f"Shape: {matrix_a.shape}")
    
    print("\nMatrix B:")
    print(matrix_b)
    print(f"Shape: {matrix_b.shape}")
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    print(f"Shape: {result.shape}")
    
    # Demonstrate with random matrices of different sizes
    print("\n" + "="*35)
    print("Random matrices example:")
    
    rand_matrix_1 = np.random.rand(3, 4)
    rand_matrix_2 = np.random.rand(4, 2)
    
    rand_result = np.dot(rand_matrix_1, rand_matrix_2)
    
    print(f"Random matrix 1 shape: {rand_matrix_1.shape}")
    print(f"Random matrix 2 shape: {rand_matrix_2.shape}")
    print(f"Result shape: {rand_result.shape}")
    
    return result

if __name__ == "__main__":
    perform_matrix_multiplication()