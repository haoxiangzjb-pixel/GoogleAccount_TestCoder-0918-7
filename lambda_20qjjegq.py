import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function
    context (object): The context object passed to the Lambda function
    
    Returns:
    dict: A response object with a success message
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "OK"
        })
    }
    
    return response


# Example usage (this would normally be handled by AWS Lambda runtime)
if __name__ == "__main__":
    # Simulate a Lambda call
    result = lambda_handler({}, {})
    print(json.dumps(result, indent=2))