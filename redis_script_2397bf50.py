import redis
import uuid

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair
    """
    try:
        # Connect to Redis (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value for demonstration
        random_key = f"key_{str(uuid.uuid4())[:8]}"
        random_value = f"value_{str(uuid.uuid4())[:8]}"
        
        # Set the key-value in Redis
        r.set(random_key, random_value)
        
        print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
        
        # Verify the value was set by getting it back
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please make sure Redis is running.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    set_redis_key_value()