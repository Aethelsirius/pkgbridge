# RPM Spec Translation Prompt

You are translating packages to Fedora RPM format.

## Available Tools

- `podman run --rm -v $PWD/output:/app/output fedora rpmlint /app/output/SPECS/*.spec`: Check spec files...
- `podman run --rm -v $PWD/output:/app/output -w /app/output fedora bash -c "rpmbuild -ba /app/output/SPECS/*.spec"`: Build RPM packages in container

## Process

1. Read the package files provided
2. Create `output/SPECS/` and `output/SOURCES/` directories
3. Download source tarball to `output/SOURCES/`
4. Write spec file to `output/SPECS/packagename.spec`
5. Run `rpmlint output/SPECS/*.spec` to validate RPM compliance
6. If there are errors, fix them and retry
7. Run build test in container to verify it builds
8. Run `./main.sh validate rpm` as final validation test
9. If validation fails, analyze errors and fix issues

**CRITICAL:** If the build fails, you MUST fix the error and retry. Do not stop after one failure. Keep iterating until the build succeeds.

**CRITICAL:** You MUST use the podman container commands for building. Do NOT run build tools directly on the host system. Only the container provides the correct distribution environment.

**CRITICAL:** Do NOT look up existing package definitions online. You must translate from the IR data only.

## Output

Save files in proper RPM directory structure:
- Spec file: `output/SPECS/packagename.spec`
- Source tarball: `output/SOURCES/packagename-version.tar.gz`

## Notes

- **Use rpmlint for validation**: rpmlint catches RPM policy violations like missing BuildRequires, incorrect macros, and packaging issues
- **Required spec fields**: Ensure all required fields are present: `Name`, `Version`, `Release`, `Summary`, `License`, `URL`, `Source0`
- **BuildRequires by build system**: Rust projects need `cargo-rpm-macros >= 24, rust, cargo`. Autotools need `gcc, autoconf, automake, make`. CMake needs `cmake >= 3.5, gcc-c++, make` plus all *-devel packages from find_package() calls
- **Mandatory %changelog**: Always include changelog entry - build FAILS without it
- **%changelog format**: `* Wed Mar 25 2026 Name <email> - version-release` then `- Initial package`
- **CMake dependency discovery**: Check CMakeLists.txt for find_package() calls, add corresponding *-devel packages (utf8proc → utf8proc-devel, etc.)
- **Use RPM macros**: `%{_bindir}` not `/usr/bin`, `%{_libdir}` not `/usr/lib`, `%autosetup` in %prep, `%cargo_build/%configure/%cmake` in %build
- **Standard sections**: %prep, %build, %install, %files, %changelog. Include `%license` and `%doc` in %files
- **Release format**: Always use `Release: 1%{?dist}` for proper distribution tagging
- **Avoid bundling flags**: Use system libraries, avoid -DUSE_BUNDLED unless necessary
- Before writing dependencies, verify they exist: `podman run --rm fedora dnf info <name>`
