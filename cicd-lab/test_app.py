import unittest

from app import total


class TestTotal(unittest.TestCase):
    def test_total(self):
        self.assertEqual(total(250, 4), 1000)


if __name__ == "__main__":
    unittest.main()