#!/usr/bin/bash

# Set config file and default value //Variable with argument ("${1:-})
config="${1:-config/database.conf}"
value="${2:-WARNING}"


    # Validate allowed log levels
    if [[ $value != INFO && $value != WARNING && $value != ERROR ]]; then
        echo "Invalid value: $value" >&2
        exit 1
    fi



    # Check file exists and has read/write permissions
    if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then
        echo "Cannot read config: $config" >&2
        exit 1
    fi


# Count log_level entries and capture grep exit status
count=$(grep -c '^log_level=' "$config")
status=$?


    # Check for grep errors or incorrect number of entries
    if [[ $status -gt 1 || "$count" != 1 ]]; then
        echo "Expected exactly one log_level entry" >&2
        exit 1
    fi


    # Check if the requested value is already configured
    if grep -Fxq "log_level=$value" "$config"; then
        echo "Already configured; no change"
        exit 0
    # Check if grep encountered an actual error
    Else
        status=$?
        if  [[ $status -gt 1 ]]; then exit 1; fi  
    fi


# Create a temporary file
tmp=$(mktemp "${config}.XXXXXX") || exit 1

# Remove temporary file when script exits
trap 'rm -f -- "$tmp"' EXIT

# Copy original config and preserve permissionse
cp -p -- "$config" "$tmp" || exit 1

# Replace log_level with the requested value
sed "s/^log_level=.*/log_level=$value/" "$config" > "$tmp" || exit 1

# Replace original config with updated temporary file
mv -- "$tmp" "$config" || exit 1

# Confirm successful update
echo "Updated log_level=$value"

