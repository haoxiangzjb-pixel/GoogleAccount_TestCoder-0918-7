import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Input layer to hidden layer
        self.fc1 = nn.Linear(input_size, hidden_size)
        # Hidden layer to another hidden layer
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        # Hidden layer to output
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Apply ReLU activation to first layer
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        # Apply ReLU activation to second layer
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        return x

# Function to generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}_binary_classifier.py"

# Example usage:
if __name__ == "__main__":
    # Create a model with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Generate a random input tensor for testing
    sample_input = torch.randn(5, 10)  # 5 samples, 10 features each
    output = model(sample_input)
    print(f"Model output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Save the model's state dictionary
    torch.save(model.state_dict(), "binary_classifier_state_dict.pth")
    print("Model state dictionary saved as 'binary_classifier_state_dict.pth'")
    
    # Print model architecture
    print("\nModel Architecture:")
    print(model)