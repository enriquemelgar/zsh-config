#!/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
backup_dir="$HOME/.zsh-config-backups/$(date +%Y%m%d-%H%M%S)"

backup_if_present() {
  target=$1
  if [ -e "$target" ] || [ -L "$target" ]; then
    mkdir -p "$backup_dir"
    cp -pR "$target" "$backup_dir/"
  fi
}

backup_if_present "$HOME/.zshrc"
backup_if_present "$HOME/.zimrc"
backup_if_present "$HOME/.zprofile"
backup_if_present "$HOME/.local/bin/env"

cp "$repo_dir/.zshrc" "$HOME/.zshrc"
cp "$repo_dir/.zimrc" "$HOME/.zimrc"
cp "$repo_dir/.zprofile" "$HOME/.zprofile"
mkdir -p "$HOME/.local/bin"
cp "$repo_dir/.local/bin/env" "$HOME/.local/bin/env"
chmod 0644 "$HOME/.zshrc" "$HOME/.zimrc" "$HOME/.zprofile" "$HOME/.local/bin/env"

echo "Installed zsh configuration."
if [ -n "${backup_dir-}" ] && [ -d "$backup_dir" ]; then
  echo "Previous files backed up to: $backup_dir"
fi
echo "Open a new shell or run: exec zsh"
