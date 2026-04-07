#!/usr/bin/env python3

import json
import os
import re
import sys
from typing import Dict, Any, List

from pyrpm.spec import Spec

_SECTION_RE = re.compile(
    r"^%(prep|build|install|check|clean|description|files|"
    r"pre|post|preun|postun|pretrans|posttrans|verifyscript|"
    r"triggerpostun|triggerprein|triggerun|triggerin)"
    r"(?:\s+(.*))?$"
)


class RpmSpecParser:
    def parse_file(self, filepath: str) -> Dict[str, Any]:
        if not os.path.exists(filepath):
            raise FileNotFoundError(f"Spec file not found: {filepath}")

        spec = Spec.from_file(filepath)

        return {
            "properties": self._extract_properties(spec),
            "macros": self._extract_macros(spec),
            "tags": self._extract_tags(spec),
            "sources": self._extract_sources(spec),
            "patches": self._extract_patches(spec),
            "subpackages": self._extract_subpackages(spec),
            "sections": self._extract_sections(filepath),
        }

    def _extract_properties(self, spec: Spec) -> Dict[str, Any]:
        return {
            "name": spec.name,
            "version": spec.version,
            "release": spec.release,
            "epoch": spec.epoch,
            "summary": spec.summary,
            "license": spec.license,
            "url": spec.url,
            "group": getattr(spec, "group", None),
            "buildarch": getattr(spec, "buildarch", None),
            "excludearch": getattr(spec, "excludearch", None),
            "exclusivearch": getattr(spec, "exclusivearch", None),
        }

    def _extract_macros(self, spec: Spec) -> Dict[str, str]:
        return dict(getattr(spec, "macros", {}))

    def _extract_tags(self, spec: Spec) -> Dict[str, List[str]]:
        def to_list(reqs):
            return [str(r) for r in reqs] if reqs else []

        return {
            "requires": to_list(getattr(spec, "requires", [])),
            "build_requires": to_list(getattr(spec, "build_requires", [])),
            "provides": to_list(getattr(spec, "provides", [])),
            "obsoletes": to_list(getattr(spec, "obsoletes", [])),
            "conflicts": to_list(getattr(spec, "conflicts", [])),
        }

    def _extract_sources(self, spec: Spec) -> List[Dict[str, Any]]:
        sources = []
        sources_dict = getattr(spec, "sources_dict", {})
        for key, location in sources_dict.items():
            number = key.replace("Source", "") or "0"
            sources.append(
                {
                    "number": int(number) if number.isdigit() else number,
                    "location": location,
                }
            )
        return sources

    def _extract_patches(self, spec: Spec) -> List[Dict[str, Any]]:
        patches = []
        patches_dict = getattr(spec, "patches_dict", {})
        for key, location in patches_dict.items():
            number = key.replace("Patch", "") or "0"
            patches.append(
                {
                    "number": int(number) if number.isdigit() else number,
                    "location": location,
                }
            )
        return patches

    def _extract_subpackages(self, spec: Spec) -> List[Dict[str, Any]]:
        subpackages = []
        for pkg in getattr(spec, "packages", []):
            if not getattr(pkg, "is_subpackage", False):
                continue
            subpkg = {
                "name": pkg.name,
                "summary": getattr(pkg, "summary", None),
                "requires": [str(r) for r in getattr(pkg, "requires", [])],
                "provides": [str(r) for r in getattr(pkg, "provides", [])],
                "obsoletes": [str(r) for r in getattr(pkg, "obsoletes", [])],
                "conflicts": [str(r) for r in getattr(pkg, "conflicts", [])],
            }
            subpackages.append(subpkg)
        return subpackages

    def _extract_sections(self, filepath: str) -> Dict[str, str]:
        sections: Dict[str, str] = {}
        current_section: str | None = None
        current_lines: List[str] = []

        with open(filepath, "r", encoding="utf-8", errors="ignore") as f:
            for line in f:
                m = _SECTION_RE.match(line.strip())
                if m:
                    if current_section is not None:
                        sections[current_section] = "".join(current_lines).strip()
                    section_name = m.group(1)
                    section_opts = m.group(2) or ""
                    current_section = f"{section_name} {section_opts}".strip()
                    current_lines = []
                else:
                    if current_section is not None:
                        current_lines.append(line)

        if current_section is not None:
            sections[current_section] = "".join(current_lines).strip()

        return sections

    def to_json(self, data: Dict, indent: int = 2) -> str:
        return json.dumps(data, indent=indent, ensure_ascii=False, default=str)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <spec_file_path>", file=sys.stderr)
        sys.exit(1)

    filepath = sys.argv[1]
    parser = RpmSpecParser()

    try:
        parsed_data = parser.parse_file(filepath)
        print(parser.to_json(parsed_data))
    except Exception as e:
        print(f"Error parsing spec file: {e}", file=sys.stderr)
        sys.exit(1)
