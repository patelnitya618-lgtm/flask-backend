from flask import Flask, request

app = Flask(__name__)


@app.get("/")
def health():
    return {"status": "Flask backend is running"}


@app.post("/submit")
def submit():
    data = request.get_json()
    return {"message": f"Hello {data['name']}, we received your email {data['email']}"}


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
