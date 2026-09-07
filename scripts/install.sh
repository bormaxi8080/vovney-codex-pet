#!/bin/sh
set -eu
force=0
case "${1-}" in
  "") ;;
  --force) force=1 ;;
  *) echo "Usage: sh scripts/install.sh [--force]" >&2; exit 2 ;;
esac
[ "$#" -le 1 ] || { echo "Too many arguments" >&2; exit 2; }
repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
pet_root="${CODEX_HOME:-$HOME/.codex}/pets"
pet_dir="$pet_root/vovney"
[ -f "$repo_dir/pet.json" ] && [ -f "$repo_dir/spritesheet.webp" ] || { echo "Runtime files are missing" >&2; exit 1; }
if [ -e "$pet_dir" ] || [ -L "$pet_dir" ]; then
  [ "$force" -eq 1 ] || { echo "Vovney already exists at $pet_dir. Use --force to back it up and replace it." >&2; exit 1; }
  backup="$pet_root/vovney.backup-$(date +%Y%m%d-%H%M%S)-$$"
  mv "$pet_dir" "$backup"
  echo "Previous installation saved to $backup"
fi
mkdir -p "$pet_dir"
cp "$repo_dir/pet.json" "$repo_dir/spritesheet.webp" "$pet_dir/"
echo "Installed Vovney to $pet_dir"
echo "Relaunch Codex if needed, then select Vovney in the pet controls."
