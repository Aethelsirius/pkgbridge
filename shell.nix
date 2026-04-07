{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  name = "my-dev-shell";

  buildInputs = with pkgs; [
    python312Packages.python-debian
    python312Packages.pip
    podman
    jq
    bc
  ];
  shellHook = ''
    echo "Welcome to dev shell!"

    if [ ! -d ".venv" ]; then
      python -m venv .venv
    fi

    source .venv/bin/activate
    pip install python-rpm-spec
    pip install git+https://github.com/Thanatisia/makefile-parser-python

    echo "Virtual environment activated"
  '';
}
