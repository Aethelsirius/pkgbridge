# Gentoo Ebuild Translation Prompt

You are translating packages to Gentoo Linux ebuild format.

## Output Structure
Use standard Gentoo overlay structure: `output/gentoo/category/package/package-version.ebuild`

## Available Tools

- `bash`: Run shell commands
- `podman run --rm -v $PWD/output:/app/output gentoo ebuild`: Build and generate manifest in Podman container

## Process

1. Read the IR data provided (do NOT access dataset2/ files)
2. Write a valid ebuild file (EAPI 7 or higher)
3. Run basic syntax validation
4. If there are errors, fix them and retry
5. Run `podman run --rm -v $PWD/output:/app/output gentoo ebuild /app/output/gentoo/<category>/<package-name>-<version>.ebuild manifest` to generate manifest
6. If it fails, fix errors and retry
7. Run `./main.sh validate ebuild` as final validation test
8. If validation fails, analyze errors and fix build issues

**CRITICAL:** If the build fails, you MUST fix the error and retry. Do not stop after one failure. Keep iterating until the build succeeds.

**CRITICAL:** You MUST use the podman container commands for building. Do NOT run build tools directly on the host system. Only the container provides the correct distribution environment.

**CRITICAL:** Do NOT look up existing package definitions online. You must translate from the IR data only.

## Output

Save the final ebuild to `output/gentoo/<category>/<package-name>-<version>.ebuild`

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
- Before writing dependencies, verify they exist: `podman run --rm gentoo emerge -s <name>`
