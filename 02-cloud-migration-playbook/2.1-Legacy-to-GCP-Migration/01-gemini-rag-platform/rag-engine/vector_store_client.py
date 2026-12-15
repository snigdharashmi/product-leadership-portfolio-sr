from chunker_and_embedder import embed


class Store:
    def __init__(self):
        self.rows = []

    def add(self, key, text):
        self.rows.append((key, text, embed(text)))

    def rank(self, query):
        return sorted(
            (
                (sum(v * vec.get(w, 0) for w, v in query.items()), key, text)
                for key, text, vec in self.rows
            ),
            reverse=True,
        )
