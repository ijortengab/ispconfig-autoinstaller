#!/bin/bash

# Dependency.
[ -n "$hostname" ] || { red "Unable to proceed, variable \$hostname is empty."; x; }

# Credit: ChatGPT
# https://chatgpt.com/share/6b353942-67cc-83ec-a0ec-f130a903758a
is_valid_amavis_hostname() {
    local host=${1-}
    [[ $host =~ [^.]\.[^.]+\.?$ || ${host,,} == localhost ]]
}

if ! is_valid_amavis_hostname "$hostname"; then
    code hostname=$
    error Hostname value is invalid.; x
fi
