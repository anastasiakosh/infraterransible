import requests

def test_logs_written():
    r = requests.get("http://localhost:9200/_cat/indices?v")
    assert "app-logs" in r.text
