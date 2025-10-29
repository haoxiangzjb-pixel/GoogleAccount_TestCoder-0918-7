import numpy as np

def perform_matrix_multiplication():
    """
    This function demonstrates matrix multiplication using NumPy.
    It creates two random matrices and multiplies them.
    """
    print("Matrix Multiplication using NumPy")
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Verify with another example
    print("\n" + "="*40)
    print("Another example with different dimensions:")
    
    matrix_c = np.random.randint(1, 5, size=(2, 3))
    matrix_d = np.random.randint(1, 5, size=(3, 4))
    
    print("Matrix C (2x3):")
    print(matrix_c)
    print("\nMatrix D (3x4):")
    print(matrix_d)
    
    result_cd = np.dot(matrix_c, matrix_d)
    print("\nResult of C × D (2x4):")
    print(result_cd)
    
    return result, result_cd

if __name__ == "__main__":
    perform_matrix_multiplication()