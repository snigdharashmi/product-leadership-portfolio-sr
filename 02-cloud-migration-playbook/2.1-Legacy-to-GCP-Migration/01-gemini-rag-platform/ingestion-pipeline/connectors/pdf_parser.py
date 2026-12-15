def parse(path):
    from pypdf import PdfReader

    for i, page in enumerate(PdfReader(path).pages, 1):
        yield f"page {i}", page.extract_text() or ""
