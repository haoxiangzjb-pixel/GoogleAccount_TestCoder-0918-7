import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    return random_name

def create_binary_classifier_code():
    """Create the binary classifier model code as a string."""
    code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    """
    def __init__(self, input_size=10, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier()
    
    # Print model architecture
    print(model)
    
    # Test with a random input tensor
    sample_input = torch.randn(1, 10)  # Batch size of 1
    output = model(sample_input)
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probability): {output.item():.4f}")
'''
    return code

def save_model_to_random_file():
    """Save the binary classifier model to a randomly named file."""
    random_filename = generate_random_filename()
    model_code = create_binary_classifier_code()
    
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_filename = save_model_to_random_file()
    print(f"Created binary classifier model in file: {random_filename}")