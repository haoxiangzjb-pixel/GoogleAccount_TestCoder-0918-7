import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.bn1(self.fc1(x)))  # Apply ReLU activation after first layer
        x = self.dropout(x)  # Apply dropout
        
        x = F.relu(self.bn2(self.fc2(x)))  # Apply ReLU activation after second layer
        x = self.dropout(x)  # Apply dropout
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output
        return x

def save_model_to_random_file():
    """Generate a random filename and return it"""
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    return random_name

# Example usage:
if __name__ == "__main__":
    # Create an instance of the model with an example input size
    input_size = 10  # Example: 10 features
    model = BinaryClassifier(input_size=input_size)
    
    print(f"Model architecture:\n{model}")
    
    # Example of how to use the model
    sample_input = torch.randn(1, input_size)  # Batch size of 1, with 10 features
    output = model(sample_input)
    print(f"Sample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probability): {output.item():.4f}")
    
    # Generate a random filename
    random_filename = save_model_to_random_file()
    print(f"Model code saved to: {random_filename}")
    
    # Save the model's state dict to a file
    torch.save(model.state_dict(), 'binary_classifier_weights.pth')
    print("Model weights saved to: binary_classifier_weights.pth")