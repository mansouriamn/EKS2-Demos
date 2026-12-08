import os
import socket

from flask import Flask, jsonify

app = Flask(__name__)

VERSION = os.getenv("APP_VERSION", "v1")
ENVIRONMENT = os.getenv("APP_ENV", "classroom")


@app.route("/")
def home():
    return jsonify({
        "application": "Orders API",
        "version": VERSION,
        "environment": ENVIRONMENT,
        "hostname": socket.gethostname(),
        "message": "Welcome to Amazon EKS Training"
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    }), 200


@app.route("/ready")
def ready():
    return jsonify({
        "status": "ready"
    }), 200


@app.route("/orders")
def orders():
    return jsonify({
        "orders": [
            {
                "orderId": "1001",
                "product": "Laptop",
                "status": "CREATED"
            },
            {
                "orderId": "1002",
                "product": "Monitor",
                "status": "COMPLETED"
            }
        ]
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
