from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/health")
def health():
    return jsonify({"status": "ok", "app": "flask-api", "message": "Running behind Nginx"})


@app.route("/info")
def info():
    return jsonify({
        "project": "Linux Web Server Deployment",
        "description": "Flask API proxied by Nginx on a Linux server.",
        "endpoints": ["/api/health", "/api/info"]
    })


if __name__ == "__main__":
    # For local dev only (in production we'll use gunicorn)
    app.run(host="0.0.0.0", port=5000)
