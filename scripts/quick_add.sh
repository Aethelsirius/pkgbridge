#!/usr/bin/env bash
packages=(
    "media-sound/ncmpc"
    "media-sound/ncmpcpp"
    )

for package in "${packages[@]}"; do
    name=$(echo "$package" | cut -d/ -f2)
    if grep -q "$name" ./package_list.json; then
        echo "Package $name already exists"
        continue
    fi
    jq ".packages += [{\"name\": \"$name\", \"deb\": \"$name\", \"rpm\": \"$name\", \"pkgbuild\": \"$name\", \"nix\": \"$name\", \"ebuild\": \"$package\"}]" ./package_list.json > /tmp/package_list.json && mv /tmp/package_list.json ./package_list.json
done
