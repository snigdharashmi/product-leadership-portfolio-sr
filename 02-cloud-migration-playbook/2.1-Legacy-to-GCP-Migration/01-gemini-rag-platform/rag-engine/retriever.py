from chunker_and_embedder import embed


def retrieve(question, index, k=2, threshold=0.19):
    return [
        (key, text)
        for score, key, text in index.rank(embed(question))
        if score >= threshold
    ][:k]
