#!/usr/bin/env python3

import json
import re
import sys
from pathlib import Path
from typing import Dict, List, Any


DEP_ATTRS = {
    "buildInputs": "build",
    "nativeBuildInputs": "build",
    "propagatedBuildInputs": "runtime",
    "propagatedNativeBuildInputs": "runtime",
    "checkInputs": "test",
    "nativeCheckInputs": "test",
}

PHASES = {
    "prePatch",
    "postPatch",
    "preConfigure",
    "configurePhase",
    "postConfigure",
    "preBuild",
    "buildPhase",
    "postBuild",
    "preCheck",
    "checkPhase",
    "postCheck",
    "preInstall",
    "installPhase",
    "postInstall",
    "preFixup",
    "postFixup",
    "installCheckPhase",
    "preInstallCheck",
    "postInstallCheck",
}

FETCHER_NAMES = {
    "fetchFromGitHub",
    "fetchFromGitLab",
    "fetchFromBitbucket",
    "fetchFromSourcehut",
    "fetchurl",
    "fetchzip",
    "fetchTarball",
    "fetchgit",
    "fetchhg",
    "fetchsvn",
}


class NixParser:
    def parse_file(self, filepath: str) -> Dict[str, Any]:
        content = Path(filepath).read_text(encoding="utf-8")
        return self.parse_content(content, filepath)

    def parse_content(self, content: str, filepath: str = "") -> Dict[str, Any]:
        lines = content.splitlines()
        return self._parse_lines(lines, filepath)

    def to_json(self, data: Dict, indent: int = 2) -> str:
        return json.dumps(data, indent=indent, ensure_ascii=False)

    def _parse_lines(self, lines: List[str], filepath: str) -> Dict[str, Any]:
        result = {
            "pname": "",
            "version": "",
            "description": "",
            "homepage": "",
            "license": None,
            "sources": [],
            "dependencies": {"runtime": [], "build": [], "test": [], "optional": []},
            "functions": {"builder": ""},
            "variables": {},
            "source": filepath,
        }

        i = 0
        while i < len(lines):
            line = lines[i]
            stripped = line.strip()

            if not stripped or stripped.startswith("#"):
                i += 1
                continue

            # stdenv.mkDerivation { ... }
            if not result["functions"]["builder"]:
                m = re.match(
                    r"(\w+\.mkDerivation|build\w+Package|build\w+Module|build\w+Application)\s*\(",
                    stripped,
                )
                if not m:
                    m = re.match(
                        r".*=\s*(\w+\.mkDerivation|build\w+Package|build\w+Module|build\w+Application)\s*\(",
                        stripped,
                    )
                if not m:
                    m = re.match(r"(\w+\.buildRustPackage)\s*\(", stripped)
                if m:
                    result["functions"]["builder"] = m.group(1)
                    i += 1
                    continue

            # key = "value";
            m = re.match(r'(\w+(?:\.\w+)*)\s*=\s*"(.*)"\s*;', stripped)
            if m:
                key, value = m.group(1), m.group(2)
                self._assign(result, key, value)
                i += 1
                continue

            # pname = "htop" + ...;
            m = re.match(r'(\w+(?:\.\w+)*)\s*=\s*"(.*)"\s*\+', stripped)
            if m:
                key, value = m.group(1), m.group(2)
                self._assign(result, key, value)
                i += 1
                continue

            # key = lib.licenses.mit;
            m = re.match(r"(\w+(?:\.\w+)*)\s*=\s*([\w.]+)\s*;", stripped)
            if m:
                key, value = m.group(1), m.group(2)
                self._assign(result, key, value)
                i += 1
                continue

            # src = fetchFromGitHub { ... };
            m = re.match(r"src\s*=\s*(\w+)\s*\{", stripped)
            if m and m.group(1) in FETCHER_NAMES:
                fetcher = m.group(1)
                attrs, i = self._parse_braced_block(lines, i + 1)
                result["sources"] = self._format_fetcher(fetcher, attrs)
                continue

            # key = [ ... ];
            m = re.match(r"(\w+)\s*=\s*\[", stripped)
            if m:
                key = m.group(1)
                items, i = self._parse_bracketed_list(lines, i)
                self._assign_deps(result, key, items)
                continue

            # meta = { ... }; or meta = with lib; { ... };
            if re.match(r"meta\s*=\s*(with\s+[\w.]+\s*;\s*)?\{", stripped):
                meta, i = self._parse_meta_block(lines, i + 1)
                if meta.get("description"):
                    result["description"] = meta["description"]
                if meta.get("homepage"):
                    result["homepage"] = meta["homepage"]
                if meta.get("license"):
                    result["license"] = meta["license"]
                continue

            i += 1

        return result

    def _parse_braced_block(
        self, lines: List[str], start_index: int
    ) -> (Dict[str, str], int):
        attrs = {}
        i = start_index
        while i < len(lines):
            s = lines[i].strip()
            s_clean = re.sub(r"\s+#.*$", "", s)
            if s_clean.startswith("};") or s_clean == "}":
                i += 1
                break
            am = re.match(r'(\w+)\s*=\s*"(.*)"\s*;', s_clean)
            if am:
                attrs[am.group(1)] = am.group(2)
            else:
                am = re.match(r"(\w+)\s*=\s*(.+?)\s*;", s_clean)
                if am:
                    attrs[am.group(1)] = am.group(2).strip()
            i += 1
        return attrs, i

    def _parse_bracketed_list(
        self, lines: List[str], start_index: int
    ) -> (List[str], int):
        items = []
        i = start_index

        # Handle single-line list first
        stripped = lines[i].strip()
        after_bracket = stripped.split("[", 1)[1]
        if "]" in after_bracket:
            content_part = after_bracket.split("]")[0]
            items.extend(self._list_items(content_part))
            i += 1
            return items, i

        # Multi-line list
        i += 1
        while i < len(lines):
            s = lines[i].strip()
            s_no_comment = re.sub(r"\s+#.*$", "", s)

            # End of list
            if "]" in s_no_comment:
                before = s_no_comment.split("]")[0]
                if before.strip():
                    items.extend(self._list_items(before))
                i += 1

                # ++ continuations are ignored for simplicity.
                break

            items.extend(self._list_items(s_no_comment))
            i += 1
        return items, i

    def _parse_meta_block(
        self, lines: List[str], start_index: int
    ) -> (Dict[str, str], int):
        meta = {}
        i = start_index
        while i < len(lines):
            s = lines[i].strip()
            s_clean = re.sub(r"\s+#.*$", "", s)
            if s_clean.startswith("};") or s_clean == "}":
                i += 1
                break
            mm = re.match(r'(description|homepage)\s*=\s*"([^"]*)"\s*;', s_clean)
            if mm:
                meta[mm.group(1)] = mm.group(2)
                i += 1
                continue

            mm = re.match(r"license\s*=\s*([\w.]+)\s*;", s_clean)
            if mm:
                meta["license"] = self._clean_license(mm.group(1))
                i += 1
                continue

            i += 1
        return meta, i

    def _assign(self, result: Dict[str, Any], key: str, value: str):
        if key == "pname":
            result["pname"] = value
        elif key == "version":
            result["version"] = value

    def _assign_deps(self, result: Dict[str, Any], key: str, items: List[str]):
        dep_type = DEP_ATTRS.get(key)
        if dep_type:
            result["dependencies"][dep_type].extend(items)

    def _list_items(self, text: str) -> List[str]:
        text = text.split("[", 1)[1] if "[" in text else text

        text = re.sub(r"#.*$", "", text)
        return [token for token in text.split() if token and token not in ["#", "++"]]

    def _clean_license(self, value: str) -> str:
        parts = value.split(".")
        return parts[-1] if parts[-1] not in ("licenses", "lib") else value

    def _format_fetcher(self, fetcher: str, attrs: Dict[str, str]) -> List[str]:
        if fetcher == "fetchFromGitHub":
            owner = attrs.get("owner", "")
            repo = attrs.get("repo", "")
            rev = attrs.get("rev", "HEAD")
            if owner and repo:
                return [f"github:{owner}/{repo}/{rev}"]
        elif fetcher == "fetchurl":
            url = attrs.get("url", "")
            if url:
                return [url]
        return [f"{fetcher}(...)"]


def parse_nix(filepath: str) -> Dict[str, Any]:
    parser = NixParser()
    return parser.parse_file(filepath)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: nix_parser_line.py <nix_file>")
        sys.exit(1)

    parser = NixParser()
    result = parser.parse_file(sys.argv[1])
    print(parser.to_json(result))
