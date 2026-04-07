#!/usr/bin/env python3

import subprocess
import os
import json
import sys
from typing import Dict, Any


class PkgbuildParser:
    def __init__(self, script_path: str = "scripts/pkgbuild.sh"):
        self.script_path = script_path

    def parse_file(self, filepath: str) -> Dict[str, Any]:
        if not os.path.exists(filepath):
            raise FileNotFoundError(f"File not found: {filepath}")

        result = subprocess.run(
            ["bash", self.script_path, filepath],
            capture_output=True,
            text=True,
            cwd=".",
        )
        parts = result.stdout.split("\0\0")

        variables = {}
        functions = {}
        if parts and parts[0]:
            for pair in parts[0].split("\0"):
                if "=" in pair:
                    k, v = pair.split("=", 1)
                    variables[k] = v.strip().replace("\n\t", " ")

        in_function = False
        function_name = ""
        function_body = []

        for line in parts[1].split("\n"):
            if line.endswith("() ") or line.endswith("()"):
                function_name = line.strip()
            if line == "{ " or line == "{":
                in_function = True
            elif line == "} " or line == "}":
                in_function = False
                functions[function_name] = "\n".join(function_body)
                function_name = ""
                function_body = []
            elif in_function:
                function_body.append(line)

        return {
            **variables,
            "functions": functions,
        }

    def to_json(self, data: Dict, indent: int = 2) -> str:
        return json.dumps(data, indent=indent, ensure_ascii=False)


def parse_pkgbuild(filepath: str) -> Dict[str, Any]:
    return PkgbuildParser().parse_file(filepath)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: pkgbuild.py <pkgbuild_file>")
        sys.exit(1)

    parser = PkgbuildParser()
    parsed = parser.parse_file(sys.argv[1])
    print(parser.to_json(parsed))
