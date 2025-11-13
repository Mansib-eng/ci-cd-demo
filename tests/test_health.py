from app import create_app


def test_health_endpoint():
    app = create_app()
    client = app.test_client()

    response = client.get("/health")

    assert response.status_code == 200
    json_data = response.get_json()
    assert json_data["status"] == "OK"
