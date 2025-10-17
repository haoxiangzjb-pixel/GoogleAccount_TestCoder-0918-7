import redis
import random
import string

try:
    # Create a Redis connection
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

    # Generate a random key and value
    random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))

    # Set the key-value in Redis
    r.set(random_key, random_value)

    print(f"Set key: {random_key} with value: {random_value}")

    # Verify the value was set
    retrieved_value = r.get(random_key)
    print(f"Retrieved value for {random_key}: {retrieved_value}")
    
except redis.exceptions.ConnectionError:
    print("Redis server is not running. Here's what the code would do if Redis was available:")
    random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))
    print(f"Would set key: {random_key} with value: {random_value}")