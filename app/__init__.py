from flask import Flask, jsonify


def create_app():
    app = Flask(__name__)

    @app.route("/")
    def index():
        return "Hello from CI/CD demo!"

    @app.route("/health")
    def health():
        return jsonify(status="OK"), 200

    return app
