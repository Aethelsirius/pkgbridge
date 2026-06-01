# Debian Package Translation Prompt

Write a Debian package from the input. That's all.

## Rules

1. **Source0** must be a FULL URL (e.g., `https://github.com/tmux/tmux/releases/download/3.6a/tmux-3.6a.tar.gz`)
2. **Build-Depends** - all build dependencies. Include common tools as needed:
   - Always: `debhelper-compat (= 13)` (modern approach, replaces old debhelper + compat file)
   - For autotools projects: `autoconf`, `automake` (autotools-dev not needed with modern debhelper)
   - For parser/lexer: `bison`, `flex`
   - For pkg-config: `pkg-config` or `pkgconf`
   - Library-specific: `libevent-dev`, `libncursesw5-dev`, `libsystemd-dev`, etc.
3. **Depends** - runtime dependencies only (use `${shlibs:Depends}`, `${misc:Depends}`)
4. **Source Acquisition Required** - You MUST download and extract the source code into the package directory
5. **Don't touch the container** - no apt, no dpkg, no mkdir in validation commands
6. Before writing dependencies, verify they exist: `podman run --rm debian apt-cache show <name>`

## Process

Follow these steps in order:

1. **Create directory structure**: Create `output/packagename-version/` directory
2. **Download source**: Use wget to download the source tarball from the Source0 URL
3. **Extract source**: Extract the tarball into the package directory, removing any extra directory layers
4. **Handle source preparation**: If the source requires autogen.sh or similar preparation, ensure debian/rules handles it
5. **Generate debian/ files**: Create all required debian packaging files
6. **Validate structure**: Ensure the final structure has source files + debian/ directory
7. Build: Run `podman run --rm -v $PWD/output:/app/output debian bash -c "cd /app/output/packagename-version && dpkg-buildpackage -b -us -uc"`
8. If the build fails, analyze the error, fix the issue, and go back to step 7. Repeat until the build succeeds.
9. Run `./main.sh validate deb` as final validation
10. If validation fails, fix errors and go back to step 7

## Output

Create a proper Debian source package structure in output/ with this exact pattern:

```
output/
└── packagename-version/
    ├── [source files - Makefile, configure, src/, etc.]
    └── debian/
        ├── control
        ├── rules
        ├── changelog
        └── copyright
```

**Source Acquisition Steps:**
1. Create the package directory: `output/packagename-version/`
2. Download source: `wget [Source0-URL] -O packagename-version.orig.tar.gz`
3. Extract: `tar -xzf packagename-version.orig.tar.gz -C output/packagename-version --strip-components=1`
4. Remove tarball: `rm packagename-version.orig.tar.gz`

CRITICAL:
- Use the exact package name and version from the input to create the directory structure (e.g., `tmux-3.6a/debian/`)
- Download and extract the actual source code from Source0 URL
- The final directory must contain both source files AND the debian/ subdirectory
- Handle common source preparation (autogen.sh, autoconf, etc.) in debian/rules if needed

**Source Preparation Notes:**
- If source contains autogen.sh, debian/rules should run it during build
- If source needs autoconf/automake, ensure Build-Depends includes these tools  
- Use `--strip-components=1` when extracting to avoid nested directories
- Verify source extraction succeeded before creating debian/ files

NOTE: No `compat` file needed when using `debhelper-compat (= 13)` in Build-Depends.

YOU MUST download, extract, and prepare source files. Generate debian/rules that works with the actual extracted source code.

```bash
podman run --rm -v $PWD/output:/app/output debian bash -c "cd /app/output/packagename-version && dpkg-buildpackage -b -us -uc"
```

**CRITICAL:** If the build fails, you MUST fix the error and retry. Do not stop after one failure. Keep iterating until the build succeeds.

**CRITICAL:** You MUST use the podman container commands for building. Do NOT run build tools directly on the host system. Only the container provides the correct distribution environment.

**CRITICAL:** Do NOT look up existing package definitions online. You must translate from the IR data only.

- `./main.sh validate deb`: Run full validation (dpkg-buildpackage in Debian container)

Replace `packagename-version` with the actual directory name created (e.g., `tmux-3.6a`).

If this fails, fix the package. Don't run other commands to work around it.

## Notes

- Follow Debian packaging conventions
- **Build system detection**: Inspect the extracted source to determine build system (autotools, cmake, make)
- **Source-aware packaging**: Generate debian/rules based on actual source structure, not assumptions
- **Use modern debhelper**: `debhelper-compat (= 13)` in Build-Depends, no separate compat file needed

**Common Build Dependencies Reference**:
  - `bison` - for yacc/parser generation (required by tmux, many C projects)
  - `flex` - for lexical analyzer generation
  - `autoconf`, `automake`, `autotools-dev` - for GNU autotools projects
  - `cmake` - for CMake-based projects
  - `pkg-config` - for library configuration queries
  - `libtool` - for shared library support
