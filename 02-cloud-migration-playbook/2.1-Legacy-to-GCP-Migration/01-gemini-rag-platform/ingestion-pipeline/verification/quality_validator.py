def valid(text):
    return isinstance(text, str) and len(text.split()) >= 3 and "\x00" not in text
