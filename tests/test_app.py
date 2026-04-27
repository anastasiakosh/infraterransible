import requests

BASE_URL = "http://localhost:5000"

def test_home():
    r = requests.get(BASE_URL)
    assert r.status_code == 200

def test_error():
    r = requests.get(BASE_URL + "/error")
    assert r.status_code == 500

def test_metrics():
    r = requests.get(BASE_URL + "/metrics")
    assert r.status_code == 200
