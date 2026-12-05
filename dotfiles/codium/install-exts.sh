#!/usr/bin/env bash

# https://stackoverflow.com/questions/59895/how-do-i-get-the-directory-where-a-bash-script-is-located-from-within-the-script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

# Install extension for codium
cat "${SCRIPT_DIR}/shared-extensions.txt" | xargs -L1 -I {} codium --install-extension {}
cat "${SCRIPT_DIR}/codium-extensions.txt" | xargs -L1 -I {} codium --install-extension {}

# Install extensions for code
cat "${SCRIPT_DIR}/shared-extensions.txt" | xargs -L1 -I {} code --install-extension {}
cat "${SCRIPT_DIR}/code-extensions.txt" | xargs -L1 -I {} code --install-extension {}
