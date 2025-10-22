def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: Event data passed to the Lambda function
        context: Runtime information of the Lambda function
    
    Returns:
        dict: Response object with success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'success'
        }
    }
    
    return response