# Nix Package Expression Translation Prompt

You are translating packages to Nix package expressions for NixOS/Nixpkgs.

## Available Tools

- `nix-instantiate`: Validate Nix expression syntax
- `nix-build`: Build package from expression
- `podman run --rm -v $PWD/output:/app/output nix`: Build in Nix container

## Process

1. Read the IR data provided
2. Write a valid Nix expression to `output/default.nix`
3. Run `nix-instantiate --eval output/default.nix` to validate syntax
4. If there are errors, fix them and retry
5. Run `./main.sh validate nix` as final validation test
6. If validation fails, analyze errors and fix issues

## Output

Save the final expression to `output/default.nix`

## Notes

- Use `stdenv.mkDerivation` for most packages
- Use `fetchFromGitHub` for GitHub sources, `fetchurl` for others
- Convert licenses to `lib.licenses.*` format (GPL-3.0-only → gpl3Only)
- Use placeholder hashes (fixed later)
- Build tools go in `nativeBuildInputs`, runtime deps in `buildInputs`
- Follow NixOS packaging conventions
- Don't use distribution-specific commands
