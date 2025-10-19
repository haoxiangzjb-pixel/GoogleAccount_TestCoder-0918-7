from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """
    A Flask route that returns JSON data
    """
    sample_data = {
        "message": "Hello from Flask API!",
        "status": "success",
        "data": {
            "users": [
                {"id": 1, "name": "Alice", "email": "alice@example.com"},
                {"id": 2, "name": "Bob", "email": "bob@example.com"},
                {"id": 3, "name": "Charlie", "email": "charlie@example.com"}
            ],
            "total_count": 3
        }
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """
    Home route
    """
    return jsonify({"message": "Welcome to the Flask app!"})

if __name__ == '__main__':
    # Get the port from environment variable or default to 5000
    port = int(os.environ.get('PORT', 5000))
    app.run(debug=True, host='0.0.0.0', port=port)
