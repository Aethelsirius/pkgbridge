# Nix Package Expression Translation Prompt

You are translating packages to Nix package expressions for NixOS/Nixpkgs.

## Available Tools

- `nix-instantiate`: Validate Nix expression syntax
- `podman run --rm -v $PWD/output:/app/output -w /app/output nixos bash -c "nix-build default.nix"`: Build package in container

## Process

1. Read the IR data provided
2. Write a valid Nix expression to `output/default.nix`
3. Run `podman run --rm -v $PWD/output:/app/output -w /app/output nixos bash -c "nix-instantiate --eval default.nix && nix-build default.nix"` — if it fails with a hash mismatch, extract the correct hash from the error and update the expression. Repeat until syntax and hash validation pass.
4. If there are errors, fix them and retry
5. Run `./main.sh validate nix` as final validation test
6. If validation fails, analyze errors and fix issues

**CRITICAL:** If the build fails, you MUST fix the error and retry. Do not stop after one failure. Keep iterating until the build succeeds.

**CRITICAL:** You MUST use the podman container for building (the command in step 3). Do NOT run nix-build directly on the host system. The container provides the correct nixpkgs version and isolated build environment.

**CRITICAL:** Do NOT look up existing package definitions online. You must translate from the IR data only.

## Output

Save the final expression to `output/default.nix`

## Notes

- Use `stdenv.mkDerivation` for most packages
- Use `fetchFromGitHub` for GitHub sources, `fetchurl` for others
- Convert licenses to `lib.licenses.*` format (GPL-3.0-only → gpl3Only)
- Build tools go in `nativeBuildInputs`, runtime deps in `buildInputs`
- Follow NixOS packaging conventions
- Don't use distribution-specific commands
- Before writing dependencies, verify they exist: `podman run --rm nixos nix search nixpkgs <name>`
