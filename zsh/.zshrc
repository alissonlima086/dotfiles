export EDITOR=nvim

HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"

setopt AUTO_CD
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

autoload -Uz compinit
compinit

# Aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# PATH
path=(
    "$HOME/.config/hypr/scripts"
    "$HOME/.local/bin"
    $path
)

# Prompt
eval "$(starship init zsh)"
