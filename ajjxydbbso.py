from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        "message": "Hello, this is JSON data from Flask!",
        "status": "success",
        "data": {
            "id": 123,
            "name": "Sample Item",
            "value": 42,
            "tags": ["flask", "json", "api"]
        }
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({"message": "Welcome to the Flask JSON API!"})

if __name__ == '__main__':
    app.run(debug=True)