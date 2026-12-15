import math, re
from collections import Counter


def chunks(text, size=100, overlap=15):
    if not 0 <= overlap < size:
        raise ValueError("Invalid overlap")
    words = text.split()
    for start in range(0, len(words), size - overlap):
        yield " ".join(words[start : start + size])
        if start + size >= len(words):
            break


def embed(text):
    """Unit-length sparse term vector for the offline demo."""
    counts = Counter(
        w
        for w in re.findall(r"\w+", text.lower())
        if w not in "the a is what how of to in for and".split()
    )
    length = math.sqrt(sum(n * n for n in counts.values()))
    return {w: n / length for w, n in counts.items()}
