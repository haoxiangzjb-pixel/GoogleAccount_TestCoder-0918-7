import numpy as np

def matrix_multiply_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("-" * 35)
    
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: ({matrix_a.shape[0]}×{matrix_a.shape[1]}) × ({matrix_b.shape[0]}×{matrix_b.shape[1]}) = ({result.shape[0]}×{result.shape[1]})")
    
    return result

if __name__ == "__main__":
    result_matrix = matrix_multiply_demo()