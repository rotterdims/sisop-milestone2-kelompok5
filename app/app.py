import os
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def index():
    return jsonify({
        "status": "running",
        "service": "sisop-milestone2-backend",
        "db_name": os.getenv("DB_NAME", "not_set")
    })

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

if __name__ == "__main__":
    port = int(os.getenv("APP_PORT", 8000))
    app.run(host="127.0.0.1", port=port)