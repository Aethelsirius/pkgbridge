#!/usr/bin/env bash

file="$1"

if [[ -z "$file" ]]; then
    echo "Usage: $0 <file>"
    exit 1
fi

vars_before=$(compgen -v)
functions_before=$(typeset -f)

source "$file"

vars_after=$(compgen -v)
functions_after=$(typeset -f)

new_vars=$(diff <(echo "$vars_before") <(echo "$vars_after") | grep "> " | sed 's/> //g' | grep -vE "vars_before|functions_before")
new_functions=$(diff <(echo "$functions_before") <(echo "$functions_after") | grep "> " | sed 's/> //g')

for var in $new_vars; do
    if [[ "$(declare -p "$var" 2>/dev/null)" == "declare -a"* ]]; then
        eval 'elements="${'"$var"'[*]}"'
        printf "%s=(%s)\0" "$var" "$elements"
    else
        printf "%s=%s\0" "$var" "${!var}"
    fi
done
printf "\0"
echo "$new_functions"
