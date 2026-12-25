# Loaded automatically by kitty after the user Zsh configuration.
[[ -o interactive ]] || return

typeset -U path
path=("$HOME/.local/bin" $path)
[[ -d /opt/homebrew/bin ]] && path=(/opt/homebrew/bin $path)
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE
setopt AUTO_CD INTERACTIVE_COMMENTS
if (( ! $+functions[compdef] )); then
    autoload -Uz compinit
    compinit
fi
bindkey -v
KEYTIMEOUT=10
bindkey '^?' backward-delete-char
bindkey '^R' history-incremental-search-backward
bindkey -M viins '^[[A' up-line-or-history
bindkey -M viins '^[[B' down-line-or-history
if (( $+commands[starship] )); then
    export STARSHIP_CONFIG="${KITTY_CONFIG_DIRECTORY:-${XDG_CONFIG_HOME:-$HOME/.config}/kitty}/starship.toml"
    eval "$(starship init zsh)"
else
    PROMPT='%F{blue}%~%f %# '
fi

# Fish-like suggestions from command history.
source "${KITTY_CONFIG_DIRECTORY:-${XDG_CONFIG_HOME:-$HOME/.config}/kitty}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
