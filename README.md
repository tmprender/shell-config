# shell-config

Personal macOS Zsh configuration and declarative CLI tool bootstrapper.

## Contents

- **`.zshrc`** — Lightweight Zsh prompt, aliases, `pyenv` initialization, and standard completions.
- **`tools.txt`** — Declarative manifest mapping external Git repositories to executable commands in `~/.local/bin`.
- **`install.sh`** — Bootstrap script that symlinks `.zshrc`, clones any missing CLI repositories into `~/workspace/`, and links their entry points into `~/.local/bin`.

## Setup

Clone the repository and run the bootstrap script on any new macOS machine:

```bash
git clone https://github.com/tmprender/shell-config.git ~/workspace/shell-config
cd ~/workspace/shell-config
chmod +x install.sh
./install.sh

# Reload shell
exec zsh
```

*(Note: Ensure `~/.local/bin` is exported in your local `~/.zshenv` or `~/.zprofile` so linked utilities are available globally across interactive shells, subshells, and background tools.)*

## Managing CLI Tools (`tools.txt`)

External CLI utilities are tracked in their own repositories and declared in `tools.txt` using the format `<repo_url> <entrypoint_in_repo> <command_name>`:

```text
https://github.com/tmprender/sec-cli.git sec sec
https://github.com/tmprender/flatten_json.git flatten.py  fj
```

To add a new CLI tool later, append a line to `tools.txt` and re-run `./install.sh`.
