FROM docker.io/nixos/nix:latest

RUN nix-env -iA nixpkgs.gnumake nixpkgs.gcc

WORKDIR /app

RUN mkdir -p /etc/nix && echo "experimental-features = nix-command flakes" > /etc/nix/nix.conf

RUN nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs && \
nix-channel --update

ENV NIX_PATH=nixpkgs=/root/.nix-defexpr/channels/nixpkgs
