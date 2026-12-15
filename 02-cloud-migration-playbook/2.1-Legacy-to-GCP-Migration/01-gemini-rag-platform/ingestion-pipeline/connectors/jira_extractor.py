import json
from pathlib import Path


def parse(path):
    for item in json.loads(Path(path).read_text(encoding="utf8"))["issues"]:
        fields = item["fields"]
        yield item["key"], fields["summary"] + " " + str(
            fields.get("description") or ""
        )
