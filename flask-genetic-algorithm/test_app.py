import unittest
import json
from app import app

class FlaskAPITestCase(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        """Set up testing environment before tests run"""
        # Create a test client
        cls.client = app.test_client()
        app.config['TESTING'] = True

    def test_home_page(self):
        """Test if the home route is accessible"""
        response = self.client.get('/')
        self.assertEqual(response.status_code, 200)
        self.assertIn(b'Algoritma Genetika', response.data)

    def test_scheduling_page(self):
        """Test if the scheduling UI page loads"""
        response = self.client.get('/scheduling')
        self.assertEqual(response.status_code, 200)

    def test_api_semesters(self):
        """Test the GET /api/semesters endpoint"""
        response = self.client.get('/api/semesters')
        self.assertEqual(response.status_code, 200)
        data = json.loads(response.data)
        self.assertIsInstance(data, list)
        
        # If there are semesters, verify structure
        if len(data) > 0:
            self.assertIn('id', data[0])
            self.assertIn('name', data[0])

    def test_api_offerings_invalid_semester(self):
        """Test the GET /api/offerings/<semester> with a dummy ID"""
        dummy_id = 999999
        response = self.client.get(f'/api/offerings/{dummy_id}')
        self.assertEqual(response.status_code, 200)
        data = json.loads(response.data)
        self.assertIsInstance(data, list)
        self.assertEqual(len(data), 0)

    def test_api_validate_empty_schedule(self):
        """Test POST /api/schedule/validate/<id> with empty schedule payload"""
        semester_id = 800003 # Genap 2026
        payload = {"schedule": []}
        response = self.client.post(
            f'/api/schedule/validate/{semester_id}',
            data=json.dumps(payload),
            content_type='application/json'
        )
        self.assertIn(response.status_code, [200, 400])
        
        if response.status_code == 200:
            data = json.loads(response.data)
            self.assertEqual(data.get("status"), "success")

if __name__ == '__main__':
    unittest.main()
