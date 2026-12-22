#!/usr/bin/env bash

# Variables
logs="$1"
errors="reports/errors.txt"

mkdir -p reports
grep -E '^[0-9-]+ [0-9:]+ ERROR ' "$logs" > "$errors"
