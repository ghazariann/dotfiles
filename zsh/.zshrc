# Enable command history in zsh
HISTFILE=~/.zsh_history           # File to save history
HISTSIZE=10000                    # Max number of commands to save in memory
SAVEHIST=10000                    # Max number of commands to save in history file
setopt append_history             # Append to history rather than overwrite it
setopt hist_ignore_dups           # Don't save duplicate commands in history
setopt hist_ignore_space          # Don't save commands starting with a space
setopt share_history              # Share history across all zsh sessions

# Customize Zsh prompt to show user, host, and path with $
export PS1="%F{green}%n@%m%F{white}:%F{blue}%~%F{white}$( [[ $EUID -eq 0 ]] && echo '# ' || echo '$ ' )%f"

# zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
# bindkey '^I' autosuggest-accept
# fzf Configuration
export FZF_DEFAULT_OPTS="--height 40% --reverse --border"
# Load fzf key bindings and completion for zsh
if [[ -f ~/.fzf.zsh ]]; then
    source ~/.fzf.zsh
elif [[ -f ~/.fzf/shell/key-bindings.zsh ]]; then
    source ~/.fzf/shell/key-bindings.zsh
fi

# Bind Ctrl+R to fzf history search (only if the widget exists)
if [[ -n $(bindkey -l | grep fzf-history-widget) ]]; then
    bindkey '^R' fzf-history-widget
fi
