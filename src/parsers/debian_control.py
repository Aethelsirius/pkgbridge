#!/usr/bin/env python3
import json
from typing import Dict, List
from debian import deb822


class DebianControlParser:
    def __init__(self):
        pass

    def parse_file(self, filepath: str) -> Dict:
        with open(filepath, "r", encoding="utf-8") as f:
            content = f.read()
        return self.parse_content(content)

    def parse_content(self, content: str) -> Dict:
        paragraphs = list(deb822.Deb822.iter_paragraphs(content))
        if not paragraphs:
            return {}

        result = dict(paragraphs[0])

        if len(paragraphs) > 1:
            result["binary_packages"] = [dict(p) for p in paragraphs[1:]]

        return result

    def to_json(self, data: Dict, indent: int = 2) -> str:
        return json.dumps(data, indent=indent, ensure_ascii=False)


if __name__ == "__main__":
    import sys

    parser = DebianControlParser()
    if len(sys.argv) != 2:
        print("Usage: debian_control.py <control_file>")
        sys.exit(1)
    filepath = sys.argv[1]
    try:
        result = parser.parse_file(filepath)
        print(parser.to_json(result))
    except FileNotFoundError:
        print(f"Debian control file not found: {filepath}")
        sys.exit(1)
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)
