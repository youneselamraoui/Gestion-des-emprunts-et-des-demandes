from django.test import SimpleTestCase
from django.urls import get_resolver


class SmokeTests(SimpleTestCase):
    def test_urls_load(self):
        self.assertTrue(get_resolver().url_patterns)
