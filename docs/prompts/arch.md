# Arch Linux PKGBUILD Translation Prompt

You are translating packages to Arch Linux PKGBUILD format.

## Available Tools

- `namcap`: Check PKGBUILD for Arch Linux policy compliance (primary validation tool)
- `podman run --rm -v $PWD/output:/app/output arch makepkg`: Build in Podman container
- `shellcheck`: Validate bash syntax (optional, but namcap is preferred for PKGBUILDs)

## Process

1. Read the package files provided
2. Write a valid PKGBUILD file
3. Run `namcap PKGBUILD` to validate Arch Linux compliance and check for missing fields
4. If there are errors, fix them and retry
5. Run `./main.sh validate arch` as final validation test
6. If validation fails, analyze errors and fix issues

## Output

Save the final PKGBUILD to `output/PKGBUILD`

## Notes

- **Use namcap for validation**: namcap is specifically designed for PKGBUILD files and catches Arch Linux policy violations like missing `pkgdesc`, incorrect dependencies, and packaging issues that shellcheck would miss
- **Required PKGBUILD fields**: Ensure all required fields are present: `pkgname`, `pkgver`, `pkgrel`, `arch`, `license`, `pkgdesc`, `url`
- **Always include build tools in makedepends**: Add required build tools like `cmake` (for CMake projects), `make`, `gcc`, `autoconf`, `automake` (for autotools projects), `meson` `ninja` (for meson projects), etc. Analyze the source to determine the build system used
- Follow Arch Linux packaging conventions from the Arch Wiki
