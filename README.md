# shell-config

Personal macOS Zsh configuration and lightweight CLI utilities.

## Contents

- **`zshrc`** — Lightweight Zsh prompt, aliases, `pyenv` setup, and tab-completion rules.
- **`bin/`** — Standalone CLI utilities symlinked into `~/.local/bin`:
  - **`sec`** — Ephemeral secret runner backed by macOS Keychain (`security`).

---

## Setup

Clone the repository and symlink `zshrc` and all executables in `bin/` into your home directory so edits stay tracked in Git:

```bash
git clone https://github.com ~/workspace/shell-config
cd ~/workspace/shell-config

# Link Zsh config
ln -sf "\$(pwd)/zshrc" ~/.zshrc

# Make all scripts in bin/ executable and symlink them into ~/.local/bin
mkdir -p ~/.local/bin
chmod +x bin/*
for script in "\$(pwd)"/bin/*; do
  ln -sf "\$script" ~/.local/bin/"(basename "script")"
done

# Reload shell
exec zsh
```

*(Note: Ensure `~/.local/bin` is exported in your local `~/.zshenv` or `~/.zprofile` so linked scripts are available globally.)*

### Adding New Scripts
Drop any executable script into `bin/` (without a file extension), `chmod +x bin/<name>`, and symlink it into `~/.local/bin/`:

```bash
ln -sf "\$(pwd)/bin/<name>" ~/.local/bin/<name>
rehash
```

---

## Included Utilities

### `sec` — Ephemeral Keychain Secret Runner

`sec` wraps macOS's native `security` CLI to store API keys and tokens in your login Keychain and inject them into a single command's environment at runtime—keeping secrets off disk in plaintext and out of your persistent shell `env`.

#### Key Features
- **Zero plaintext files:** Secrets stay encrypted in macOS Keychain under a dedicated `cli-secret` namespace.
- **No persistent shell pollution:** Uses `exec env` so injected variables exist only inside the target process and vanish immediately on exit.
- **No shell history leaks:** `sec set` uses hidden input prompts so tokens never hit `~/.zsh_history`.
- **Zsh tab-completion:** Pressing `Tab` after `sec run ` or `sec rm ` autocompletes stored secret names.

#### Usage

```bash
# Store or update a secret (prompts securely)
sec set HF_TOKEN

# List all stored secret names
sec ls

# Inject one or more secrets into a single command
sec run HF_TOKEN -- hf download google/gemma-4-26b-a4b
sec run HF_TOKEN OPENAI_API_KEY -- python run_pipeline.py

# Remove a secret
sec rm HF_TOKEN

# Show help
sec --help
```
