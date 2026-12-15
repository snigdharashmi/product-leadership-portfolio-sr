def parse(path):
    from openpyxl import load_workbook

    book = load_workbook(path, read_only=True, data_only=True)
    try:
        for sheet in book:
            for i, row in enumerate(sheet.values, 1):
                yield f"{sheet.title} row {i}", " | ".join(
                    str(v) for v in row if v is not None
                )
    finally:
        book.close()
