import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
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
            "message": "Success! The Lambda function executed successfully.",
            "status": "OK"
        })
    }
    
    return response


# Example usage when running locally (not in AWS Lambda)
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('Context', (), {
        'function_name': 'test',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a4c-9801b'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))