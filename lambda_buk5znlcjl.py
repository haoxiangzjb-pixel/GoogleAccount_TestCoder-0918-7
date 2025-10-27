import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function.
        context: The runtime information of the Lambda function.
        
    Returns:
        A dictionary containing a success message with HTTP status code 200.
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


# Example invocation (this would normally be handled by AWS Lambda)
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('Context', (), {
        'function_name': 'test_lambda',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))