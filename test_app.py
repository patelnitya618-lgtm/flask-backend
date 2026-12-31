import unittest

from app import app


class AppTest(unittest.TestCase):
    def test_health(self):
        self.assertEqual(app.test_client().get("/").status_code, 200)

    def test_submit(self):
        reply = app.test_client().post("/submit", json={"name": "A", "email": "a@b.com"})
        self.assertIn("Hello A", reply.get_json()["message"])


if __name__ == "__main__":
    unittest.main()
