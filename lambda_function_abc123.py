def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message
    """
    # Log the event for debugging purposes
    print(f"Received event: {event}")
    
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success!',
            'status': 'OK'
        }
    }
    
    return response