import requests
from bs4 import BeautifulSoup

ALLOWED = {"https://example.com/"}


def crawl(url):
    if url not in ALLOWED:
        raise ValueError("URL outside approved list")
    with requests.get(url, timeout=5, allow_redirects=False, stream=True) as response:
        if response.status_code != 200 or "text/html" not in response.headers.get(
            "Content-Type", ""
        ):
            raise RuntimeError("Expected HTML")
        data = bytearray()
        for part in response.iter_content(8192):
            data.extend(part)
            if len(data) > 500000:
                raise RuntimeError("Page too large")
    return BeautifulSoup(data, "html.parser").get_text(" ", strip=True)
