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
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def save_model_to_random_file(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Creates a binary classifier model and saves the model definition to a randomly named Python file.
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create the model
    model = BinaryClassifier(input_size, hidden_size1, hidden_size2, dropout_rate)
    
    # Create the content for the file
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    Input size: {input_size}
    Hidden layer 1 size: {hidden_size1}
    Hidden layer 2 size: {hidden_size2}
    Dropout rate: {dropout_rate}
    """
    def __init__(self, input_size={input_size}, hidden_size1={hidden_size1}, hidden_size2={hidden_size2}, dropout_rate={dropout_rate}):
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
    sample_input = torch.randn(1, {input_size})  # Batch size of 1
    output = model(sample_input)
    print(f"Input shape: {{sample_input.shape}}")
    print(f"Output shape: {{output.shape}}")
    print(f"Output (probability): {{output.item():.4f}}")
'''
    
    # Write the model code to the randomly named file
    with open(random_name, 'w') as f:
        f.write(model_code)
    
    print(f"Model saved to: {random_name}")
    return random_name

# Example usage
if __name__ == "__main__":
    # Create and save a model with 10 input features to a random file
    random_filename = save_model_to_random_file(input_size=10)
    print(f"Binary classification model created and saved as {random_filename}")