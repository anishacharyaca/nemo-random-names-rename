#!/usr/bin/env bash
set -euo pipefail

install_dir="$HOME/.local/share/nemo/actions"
mkdir -p "$install_dir"

cp -f "$(dirname -- "$0")/random-rename.sh" "$install_dir/random-rename.sh"
cp -f "$(dirname -- "$0")/random-rename.nemo_action" "$install_dir/random-rename.nemo_action"
chmod +x "$install_dir/random-rename.sh"

echo "Installed to: $install_dir"
echo "Restart Nemo with: nemo --quit"
