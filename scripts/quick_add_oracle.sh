#!/usr/bin/env bash

declare -A oracle=(
)

for name in "${!oracle[@]}"; do
    cmd="${oracle[$name]}"

    jq ".packages += [{\"name\": \"$name\", \"test_command\": \"$cmd\"}]" oracle.json > /tmp/oracle.json && mv /tmp/oracle.json oracle.json

    echo "Added $name"
done
