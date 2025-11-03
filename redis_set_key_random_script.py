import redis
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def set_redis_key():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        r.set(key, value)
        
        print(f"Successfully set key '{key}' with value '{value}' in Redis")
        
        # Verify the key was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    set_redis_key()