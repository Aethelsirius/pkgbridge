# PkgBridge

Automatic conversion of Linux package definitions between distributions.
Translates package definitions between RPM spec, DEB control/rules, PKGBUILD, ebuild, and Nix formats using LLM-assisted translation with sandboxed validation.

## Quick Start

```bash
# Enter dev environment
nix-shell

# Build container images
./main.sh setup

# Translate a package (e.g., PKGBUILD → RPM)
./main.sh run -t rpm dataset/pkgbuild/ranger/PKGBUILD

# Validate/build without LLM
./main.sh validate rpm ranger

# Run batch benchmark
./main.sh benchmark -s pkgbuild -t rpm

# View results
./main.sh summary
```

## Requirements

- Nix
- OpenCode
