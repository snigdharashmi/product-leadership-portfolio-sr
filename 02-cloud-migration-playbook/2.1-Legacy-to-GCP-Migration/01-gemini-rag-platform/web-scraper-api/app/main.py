from fastapi import FastAPI, HTTPException
from requests import RequestException
from .crawler import crawl

app = FastAPI(title="Approved pages", version="1.0")


@app.get("/extract")
def extract(url: str):
    try:
        return {"url": url, "text": crawl(url)}
    except ValueError:
        raise HTTPException(403, "Unapproved URL")
    except (RequestException, RuntimeError):
        raise HTTPException(502, "Page unavailable")
