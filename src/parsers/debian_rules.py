#!/usr/bin/env python3
import json
from mkparse import mkparse


class DebianRulesParser:
    def __init__(self):
        self.parser = mkparse.Parser()

    def parse_file(self, filepath: str) -> dict:
        with open(filepath, "r", encoding="utf-8") as f:
            content = f.read()
        return self.parse_content(content)

    def parse_content(self, content: str) -> dict:
        targets, variables, _ = self.parser.parse_makefile_string(content)
        return {"targets": targets, "variables": variables}

    def to_json(self, data: dict, indent: int = 2) -> str:
        return json.dumps(data, indent=indent, ensure_ascii=False)


if __name__ == "__main__":
    import sys

    parser = DebianRulesParser()
    if len(sys.argv) != 2:
        print("Usage: debian_rules.py <rules_file>")
        sys.exit(1)
    filepath = sys.argv[1]
    try:
        result = parser.parse_file(filepath)
        print(parser.to_json(result))
    except FileNotFoundError:
        print(f"Debian rules file not found: {filepath}")
        sys.exit(1)
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)
