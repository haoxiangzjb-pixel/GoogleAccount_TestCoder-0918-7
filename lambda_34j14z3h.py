import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains data for the event
    context (object): The context object that provides runtime information
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! AWS Lambda function executed successfully.",
            "status": "ok"
        })
    }
    
    return response


# Example usage when running locally (not in AWS Lambda)
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('obj', (object,), {'function_name': 'test'})()
    
    result = lambda_handler(test_event, test_context)
    print("Lambda response:", result)