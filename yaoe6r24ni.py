from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/data')
def get_json_data():
    """Route that returns JSON data"""
    data = {
        'message': 'Hello from Flask JSON route!',
        'status': 'success',
        'data': {
            'id': 123,
            'name': 'Sample Data',
            'items': ['item1', 'item2', 'item3']
        }
    }
    return jsonify(data)

@app.route('/')
def home():
    """Home route"""
    return "Flask app with JSON route is running!"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)