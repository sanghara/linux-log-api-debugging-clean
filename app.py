from flask import Flask, jsonify, request
import time
import logging

app = Flask(__name__)

# Configure logging
logging.basicConfig(
    filename='app.log',
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)

@app.route("/")
def home():
    logging.info("Home endpoint accessed")
    return "API is running"

@app.route("/api/data")
def get_data():
    logging.info("Data endpoint hit")

    # Simulate slow response
    time.sleep(2)

    return jsonify({"status": "success", "data": "Sample data"})

@app.route("/api/error")
def error():
    logging.error("Error endpoint triggered")
    return 1/0   # Intentional crash

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
