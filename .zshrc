# Prevent duplicate entries in $PATH
typeset -U path

### PROMPT ###
PROMPT='%F{cyan}%n%f@%F{green}%m:%F{yellow}%~%f$ '

### ALIASES ###
alias ls="ls -G"
alias ll="ls -alFG"
alias python="python3"
alias fj="python3 $HOME/workspace/flatten_json/flatten.py"
alias src="exec zsh"

### PYENV ###
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init - zsh)"
  command -v pyenv-virtualenv-init >/dev/null 2>&1 && eval "$(pyenv virtualenv-init -)"
fi

### COMPLETIONS ###
autoload -Uz compinit && compinit

# Autocomplete for 'sec' Keychain runner
_sec_complete() {
  local -a subcmds secrets
  subcmds=(
    'set:Store or update a secret'
    'ls:List stored secrets'
    'rm:Remove a secret'
    'run:Run command with injected secrets'
  )
  if (( CURRENT == 2 )); then
    _describe 'command' subcmds
  elif [[ "${words[2]}" == (run|rm) ]]; then
    secrets=(${(f)"$(sec ls 2>/dev/null)"})
    _describe 'secret' secrets
  fi
}
compdef _sec_complete sec

