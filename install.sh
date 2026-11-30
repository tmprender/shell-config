#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"
WORKSPACE="$HOME/workspace"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$WORKSPACE" "$BIN_DIR"

# 1. Symlink Zsh config
ln -sf "$REPO_DIR/.zshrc" "$HOME/.zshrc"

# 2. Symlink any local scripts in shell-config/bin/ (if present)
if [[ -d "$REPO_DIR/bin" ]]; then
  for script in "$REPO_DIR"/bin/*; do
    [[ -f "$script" ]] || continue
    chmod +x "$script"
    ln -sf "$script" "$BIN_DIR/$(basename "$script")"
  done
fi

# 3. Clone and symlink external CLI tools declared in tools.txt
if [[ -f "$REPO_DIR/tools.txt" ]]; then
  while read -r repo_url entrypoint cmd_name; do
    # Skip blank lines and comments
    [[ -z "$repo_url" || "$repo_url" == \#* ]] && continue

    repo_name="$(basename "$repo_url" .git)"
    target_dir="$WORKSPACE/$repo_name"

    if [[ ! -d "$target_dir" ]]; then
      echo "Cloning $repo_name..."
      git clone "$repo_url" "$target_dir"
    fi

    chmod +x "$target_dir/$entrypoint"
    ln -sf "$target_dir/$entrypoint" "$BIN_DIR/$cmd_name"
    echo "Linked $cmd_name -> $target_dir/$entrypoint"
  done < "$REPO_DIR/tools.txt"
fi

echo "Done. Run 'exec zsh' to reload your shell."

