# Gentoo Ebuild Translation Prompt

You are translating packages to Gentoo Linux ebuild format.

## Output Structure
Use standard Gentoo overlay structure: `output/overlay-name/category/package/package-version.ebuild`

## Available Tools

- `bash`: Run shell commands
- `podman run --rm -v $PWD/output:/app/output gentoo ebuild`: Build and generate manifest in Podman container
- `namcap` (optional): Check ebuild for common issues

## Process

1. Read the IR data provided (do NOT access dataset2/ files)
2. Write a valid ebuild file (EAPI 7 or higher)
3. Run basic syntax validation
4. If there are errors, fix them and retry
5. Run `podman run --rm -v $PWD/output:/app/output gentoo ebuild /app/output/<package-name>.ebuild manifest` to generate manifest
6. If it fails, fix errors and retry
7. Run `./main.sh validate gentoo` as final validation test
8. If validation fails, analyze errors and fix build issues

## Output

Save the final ebuild to `output/<package-name>.ebuild`

## License Format Requirements

**CRITICAL**: Convert SPDX license identifiers to Gentoo format using these mappings:

- `GPL-3.0-only` → `GPL-3`
- `GPL-3.0-or-later` → `GPL-3+`  
- `GPL-2.0-only` → `GPL-2`
- `GPL-2.0-or-later` → `GPL-2+`
- `LGPL-3.0-only` → `LGPL-3`
- `LGPL-3.0-or-later` → `LGPL-3+`
- `LGPL-2.1-only` → `LGPL-2.1`
- `LGPL-2.1-or-later` → `LGPL-2.1+`
- `MIT` → `MIT`
- `Apache-2.0` → `Apache-2.0`
- `BSD-2-Clause` → `BSD-2`
- `BSD-3-Clause` → `BSD`

Always use Gentoo traditional license names, NOT SPDX identifiers.

## Notes

- Use EAPI 7 or higher
- Use `BDEPEND` for build-time dependencies, `DEPEND` for runtime
- Use `src_compile`, `src_install`, etc. functions
- Follow Gentoo ebuild writing conventions
- Don't use Debian-specific or RPM-specific commands
