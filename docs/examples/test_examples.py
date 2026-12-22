import json
import tempfile
import threading
import unittest
from http.client import HTTPConnection
from pathlib import Path

from api import HTTPServer, Tasks
from sortieren import plan


class Examples(unittest.TestCase):
    def test_plan(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            (path / "A.JPG").touch()
            (path / "B.txt").touch()
            self.assertEqual(list(plan(path)), [
                "A.JPG -> Bilder/A.JPG", "B.txt -> Sonstige/B.txt"])
            self.assertEqual(sorted(p.name for p in path.iterdir()), ["A.JPG", "B.txt"])

    def test_api(self):
        with HTTPServer(("127.0.0.1", 0), Tasks) as server:
            worker = threading.Thread(target=server.serve_forever)
            worker.start()
            try:
                client = HTTPConnection(*server.server_address, timeout=3)
                for url, code, data in [
                    ("/tasks", 200, [{"id": 1, "title": "Test"}]),
                    ("/missing", 404, {"error": 404}),
                ]:
                    client.request("GET", url)
                    response = client.getresponse()
                    self.assertEqual(response.status, code)
                    self.assertEqual(json.load(response), data)
            finally:
                server.shutdown()
                worker.join()


if __name__ == "__main__":
    unittest.main()
