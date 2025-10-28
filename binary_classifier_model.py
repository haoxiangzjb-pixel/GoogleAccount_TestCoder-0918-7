import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string
import os

# Set PyTorch to use CPU to avoid CUDA-related issues
os.environ['CUDA_VISIBLE_DEVICES'] = ''

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification output
        return x

# Function to generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"binary_classifier_{random_string}.py"

# Example usage:
if __name__ == "__main__":
    # Create an instance of the model (with input size of 10 features)
    model = BinaryClassifier(input_size=10, hidden_size=64)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Test the model with a random input
    test_input = torch.randn(5, 10)  # 5 samples with 10 features each
    output = model(test_input)
    print(f"\nTest output shape: {output.shape}")
    print(f"Test output: {output.flatten()}")
    
    # Generate a random filename and save this code to that file
    import os
    random_filename = generate_random_filename()
    current_file_path = __file__
    
    # Read the current file content
    with open(current_file_path, 'r') as f:
        content = f.read()
    
    # Write to the new random filename
    with open(f"/workspace/{random_filename}", 'w') as f:
        f.write(content)
    
    print(f"\nModel code saved to: {random_filename}")