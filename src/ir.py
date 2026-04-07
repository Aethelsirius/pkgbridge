#!/usr/bin/env python3

from dataclasses import dataclass, field
from typing import Dict, List, Optional, Any
import json


@dataclass
class PackageIR:
    name: str = ""
    version: str = ""
    description: Optional[str] = None
    url: Optional[str] = None
    license: Optional[str] = None
    sources: List[str] = field(default_factory=list)
    dependencies: Dict[str, List[str]] = field(
        default_factory=lambda: {
            "runtime": [],
            "build": [],
            "test": [],
            "optional": [],
        }
    )
    functions: Optional[Dict[str, str]] = None
    variables: Optional[Dict[str, Any]] = None
    source_format: str = ""
    source_file: str = ""

    def to_dict(self) -> Dict[str, Any]:
        return {
            "name": self.name,
            "version": self.version,
            "description": self.description,
            "url": self.url,
            "license": self.license,
            "sources": self.sources,
            "dependencies": self.dependencies,
            "functions": self.functions,
            "variables": self.variables,
            "source_format": self.source_format,
            "source_file": self.source_file,
        }

    def to_json(self, indent: int = 2) -> str:
        return json.dumps(self.to_dict(), indent=indent, ensure_ascii=False)

    @classmethod
    def from_pkgbuild(cls, pkgbuild_path: str) -> "PackageIR":
        from parsers.pkgbuild import parse_pkgbuild

        parsed = parse_pkgbuild(pkgbuild_path)

        name = parsed["pkgname"]
        version = parsed["pkgver"]
        description = parsed.get("pkgdesc", "")
        url = parsed.get("url", "")
        license = parsed.get("license", "")
        sources = parsed.get("source", [])
        runtime_deps = parsed.get("depends", [])
        build_deps = parsed.get("makedepends", [])
        optional_deps = parsed.get("checkdepends", [])
        functions = parsed.get("functions", {})

        variables = {}

        standard_fields = {
            "pkgname",
            "pkgver",
            "pkgdesc",
            "url",
            "license",
            "source",
            "depends",
            "makedepends",
            "checkdepends",
            "optdepends",
            "functions",
        }
        for k, v in parsed.items():
            if k not in standard_fields and v:
                variables[k] = v

        return cls(
            name=name,
            version=version,
            description=description,
            url=url,
            license=license,
            sources=sources,
            dependencies={
                "runtime": runtime_deps,
                "build": build_deps,
                "test": [],
                "optional": optional_deps,
            },
            functions=functions,
            variables=variables,
            source_format="pkgbuild",
            source_file=pkgbuild_path,
        )

    @classmethod
    def from_debian(cls, control_path: str, rules_path: str) -> "PackageIR":
        from parsers.debian_control import DebianControlParser
        from parsers.debian_rules import DebianRulesParser

        control_parser = DebianControlParser()
        rules_parser = DebianRulesParser()
        control_data = control_parser.parse_file(control_path)
        rules_data = rules_parser.parse_file(rules_path)
        binary_packages = control_data.get("binary_packages", [])

        name = control_data.get("Source", "")
        version = ""
        url = control_data.get("Homepage", "")

        description = ""
        if binary_packages:
            description = binary_packages[0].get("Description", "")

        build_deps = []
        if "Build-Depends" in control_data:
            deps_str = control_data["Build-Depends"]
            build_deps = [d.strip() for d in deps_str.split(",")]
        runtime_deps = []
        if binary_packages and "Depends" in binary_packages[0]:
            deps_str = binary_packages[0]["Depends"]
            runtime_deps = [d.strip().split(":")[0] for d in deps_str.split(",")]

        targets = rules_data.get("targets", {})
        functions = {k: "\n".join(v.get("statements", [])) for k, v in targets.items()}

        variables = {}

        explicit_source_fields = {
            "Source",
            "Version",
            "Description",
            "Homepage",
            "Build-Depends",
            "Depends",
            "binary_packages",
        }
        for key, value in control_data.items():
            if key not in explicit_source_fields:
                variables[key.lower().replace("-", "_")] = value

        explicit_binary_fields = {"Package", "Architecture", "Depends", "Description"}
        if binary_packages:
            for key, value in binary_packages[0].items():
                if key not in explicit_binary_fields:
                    variables[f"binary_{key.lower().replace('-', '_')}"] = value

        variables["rules_targets"] = targets
        variables["rules_variables"] = rules_data.get("variables", {})
        variables["binary_packages"] = binary_packages
        return cls(
            name=name,
            version=version,
            description=description,
            url=url,
            sources=[],
            dependencies={
                "runtime": runtime_deps,
                "build": build_deps,
                "test": [],
                "optional": [],
            },
            functions=functions,
            variables=variables,
            source_format="control",
            source_file=control_path,
        )

    @classmethod
    def from_rpm(cls, spec_path: str) -> "PackageIR":
        from parsers.rpm import RpmSpecParser

        parser = RpmSpecParser()
        data = parser.parse_file(spec_path)

        props = data.get("properties", {})
        name = props.get("name", "") or ""
        version = props.get("version", "") or ""
        release = props.get("release", "") or ""
        if release:
            version = f"{version}-{release}"

        description = props.get("summary", "") or ""
        url = props.get("url", "") or ""
        license = props.get("license", "") or ""

        sources = [s.get("location", "") for s in data.get("sources", [])]

        tags = data.get("tags", {})
        deps = tags.get("requires", [])
        build_deps = tags.get("build_requires", [])

        sections = data.get("sections", {})
        functions = {
            "prepare": sections.get("prep", ""),
            "build": sections.get("build", ""),
            "check": sections.get("check", ""),
            "install": sections.get("install", ""),
        }

        variables = {
            "epoch": props.get("epoch"),
            "group": props.get("group"),
            "patches": data.get("patches", []),
            "subpackages": data.get("subpackages", []),
            "macros": data.get("macros", {}),
            "provides": tags.get("provides", []),
            "conflicts": tags.get("conflicts", []),
            "obsoletes": tags.get("obsoletes", []),
            "buildarch": props.get("buildarch"),
            "excludearch": props.get("excludearch"),
        }
        variables = {k: v for k, v in variables.items() if v}

        return cls(
            name=name,
            version=version,
            description=description,
            url=url,
            license=license,
            sources=sources,
            dependencies={
                "runtime": deps,
                "build": build_deps,
                "test": [],
                "optional": [],
            },
            functions=functions,
            variables=variables,
            source_format="spec",
            source_file=spec_path,
        )

    @classmethod
    def from_ebuild(cls, ebuild_path: str) -> "PackageIR":
        from parsers.ebuild import parse_ebuild

        parsed = parse_ebuild(ebuild_path)

        name = parsed["PN"]
        version = parsed["PV"]
        description = parsed.get("DESCRIPTION", "")
        url = parsed.get("HOMEPAGE", "")
        license = parsed.get("LICENSE", "")
        sources = parsed.get("SRC_URI", [])
        runtime_deps = parsed.get("DEPEND", [])
        build_deps = parsed.get("BDEPEND", [])
        optional_deps = parsed.get("PDEPEND", [])
        functions = parsed.get("functions", {})

        variables = {}
        standard_fields = [
            "PN",
            "PV",
            "DESCRIPTION",
            "HOMEPAGE",
            "LICENSE",
            "SRC_URI",
            "DEPEND",
            "BDEPEND",
            "PDEPEND",
            "functions",
        ]

        for k, v in parsed.items():
            if k not in standard_fields:
                variables[k] = v

        return cls(
            name=name,
            version=version,
            description=description,
            url=url,
            license=license,
            sources=sources,
            dependencies={
                "runtime": runtime_deps,
                "build": build_deps,
                "test": [],
                "optional": optional_deps,
            },
            functions=functions,
            variables=variables,
            source_format="ebuild",
            source_file=ebuild_path,
        )

    @classmethod
    def from_nix(cls, nix_path: str) -> "PackageIR":
        from parsers.nix import NixParser

        parser = NixParser()
        parsed = parser.parse_file(nix_path)

        name = parsed.get("pname", "")
        version = parsed.get("version", "")
        description = parsed.get("description") or None
        url = parsed.get("homepage") or None
        license_val = parsed.get("license")
        sources = parsed.get("sources", [])
        deps = parsed.get(
            "dependencies", {"runtime": [], "build": [], "test": [], "optional": []}
        )
        functions = parsed.get("functions")

        variables = {
            k: v
            for k, v in parsed.items()
            if k
            not in (
                "pname",
                "version",
                "description",
                "homepage",
                "license",
                "sources",
                "dependencies",
                "functions",
                "source",
            )
            and v is not None
            and v != {}
            and v != []
        } or None

        return cls(
            name=name,
            version=version,
            description=description,
            url=url,
            license=license_val,
            sources=sources,
            dependencies=deps,
            functions=functions,
            variables=variables,
            source_format="nix",
            source_file=nix_path,
        )


if __name__ == "__main__":
    import sys
    import argparse

    parser = argparse.ArgumentParser(description="Parse package to IR")
    parser.add_argument(
        "input", nargs="+", help="Input package files (for debian: control rules)"
    )
    parser.add_argument("-o", "--output", help="Output JSON file")
    args = parser.parse_args()

    inputs = args.input
    if len(inputs) == 1:
        filepath = inputs[0]
        if filepath.endswith("PKGBUILD"):
            ir = PackageIR.from_pkgbuild(filepath)
        elif filepath.endswith(".spec"):
            ir = PackageIR.from_rpm(filepath)
        elif filepath.endswith(".ebuild"):
            ir = PackageIR.from_ebuild(filepath)
        elif filepath.endswith(".nix"):
            ir = PackageIR.from_nix(filepath)
        else:
            print(f"Unsupported file type: {filepath}")
            sys.exit(1)
    elif len(inputs) == 2:
        control_path, rules_path = inputs
        ir = PackageIR.from_debian(control_path, rules_path)
    else:
        print("Usage: ir.py <file> OR ir.py <control> <rules>")
        sys.exit(1)

    json_output = ir.to_json()
    if args.output:
        with open(args.output, "w") as f:
            f.write(json_output)
    else:
        print(json_output)
