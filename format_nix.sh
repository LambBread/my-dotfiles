#!/bin/bash
find . -type f -name "*.nix" | while read -r file; do
    echo "Formatting: $file"
    nixfmt $file --indent=4
done
