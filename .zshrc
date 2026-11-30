# Prevent duplicate entries in $PATH
typeset -U path

### PROMPT ###
PROMPT='%F{cyan}%n%f@%F{green}%m:%F{yellow}%~%f$ '

### ALIASES ###
alias ls="ls -G"
alias ll="ls -alFG"
alias python="python3"
alias src="exec zsh"

### PYENV ###
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init - zsh)"
  command -v pyenv-virtualenv-init >/dev/null 2>&1 && eval "$(pyenv virtualenv-init -)"
fi
