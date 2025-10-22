import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    
    def __init__(self, input_size):
        """
        Initialize the neural network.
        
        Args:
            input_size (int): Number of input features
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, 64)  # First hidden layer
        self.fc2 = nn.Linear(64, 32)          # Second hidden layer
        self.fc3 = nn.Linear(32, 1)           # Output layer (single output for binary classification)
        self.dropout = nn.Dropout(0.2)        # Dropout for regularization
        
    def forward(self, x):
        """
        Forward pass of the neural network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with logits
        """
        x = F.relu(self.fc1(x))  # Apply ReLU activation to first layer
        x = self.dropout(x)      # Apply dropout
        x = F.relu(self.fc2(x))  # Apply ReLU activation to second layer
        x = self.dropout(x)      # Apply dropout
        x = self.fc3(x)          # Output layer (no activation here, will apply sigmoid during prediction)
        
        return x

    def predict_proba(self, x):
        """
        Get prediction probabilities (apply sigmoid to output).
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output probabilities of shape (batch_size, 1)
        """
        logits = self.forward(x)
        return torch.sigmoid(logits)

    def predict(self, x):
        """
        Get binary predictions (0 or 1).
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Binary predictions of shape (batch_size, 1)
        """
        proba = self.predict_proba(x)
        return (proba > 0.5).float()


# Example usage:
if __name__ == "__main__":
    # Example: Create a model for a dataset with 10 features
    model = BinaryClassifier(input_size=10)
    
    # Example input tensor (batch_size=5, input_size=10)
    example_input = torch.randn(5, 10)
    
    # Get predictions
    outputs = model(example_input)
    probabilities = model.predict_proba(example_input)
    predictions = model.predict(example_input)
    
    print(f"Model output shape: {outputs.shape}")
    print(f"Probabilities: {probabilities.flatten()}")
    print(f"Predictions: {predictions.flatten()}")