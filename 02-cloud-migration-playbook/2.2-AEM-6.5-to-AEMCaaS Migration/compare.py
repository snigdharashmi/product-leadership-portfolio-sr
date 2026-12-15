import csv, sys


def load(path):
    with open(path, encoding="utf8") as f:
        result = {}
        for row in csv.DictReader(f):
            key = row["path"]
            if not key or key in result or not row["sha256"]:
                raise ValueError("Invalid manifest row")
            result[key] = row["sha256"]
        if not result:
            raise ValueError("Empty manifest")
        return result


if __name__ == "__main__":
    left, right = map(load, sys.argv[1:])
    diff = [
        k for k in sorted(left.keys() | right.keys()) if left.get(k) != right.get(k)
    ]
    for key in diff:
        print(
            (
                "missing"
                if key not in right
                else "extra" if key not in left else "changed"
            ),
            key,
        )
    print(len(diff), "differences")
    sys.exit(bool(diff))
