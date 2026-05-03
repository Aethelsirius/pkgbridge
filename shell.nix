{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  name = "my-dev-shell";

  buildInputs = with pkgs; [
    python312
    python312Packages.python-debian
    podman
    jq
    bc
  ];
  shellHook = ''
    echo "Welcome to dev shell!"

    if [ ! -x ".venv/bin/python" ]; then
      echo "Recreating virtual environment..."
      rm -rf .venv
      python3.12 -m venv --copies .venv
    fi
    source .venv/bin/activate

    pip show python-rpm-spec >/dev/null 2>&1 || pip install python-rpm-spec
    pip show makefile-parser >/dev/null 2>&1 || pip install git+https://github.com/Thanatisia/makefile-parser-python
    echo "Virtual environment activated"
  '';
}
