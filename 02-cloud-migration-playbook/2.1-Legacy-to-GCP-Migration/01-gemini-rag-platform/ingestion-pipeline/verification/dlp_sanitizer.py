import re


def sanitize(text):
    text = re.sub(r"[\w.+-]+@[\w.-]+", "[EMAIL]", text)
    return re.sub(r"\b\d{10,16}\b", "[NUMBER]", text)
