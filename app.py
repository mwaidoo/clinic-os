
from flask import Flask

from routes.dashboard import dashboard_bp
from routes.medical_orders import medical_orders_bp


app = Flask(__name__)


# Register application Blueprints
app.register_blueprint(dashboard_bp)
app.register_blueprint(medical_orders_bp)


if __name__ == "__main__":
    app.run(debug=True)
