# Enable command history in zsh
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt append_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt share_history

# Customize Zsh prompt to show user, host, and path with $
export PS1="%F{green}%n@%m%F{white}:%F{blue}%~%F{white}$( [[ $EUID -eq 0 ]] && echo '# ' || echo '$ ' )%f"

# zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# fzf Configuration
export FZF_DEFAULT_OPTS="--height 40% --reverse --border"
if [[ -f ~/.fzf.zsh ]]; then
    source ~/.fzf.zsh
elif [[ -f ~/.fzf/shell/key-bindings.zsh ]]; then
    source ~/.fzf/shell/key-bindings.zsh
fi

# Bind Ctrl+R to fzf history search (only if the widget exists)
if [[ -n $(bindkey -l | grep fzf-history-widget) ]]; then
    bindkey '^R' fzf-history-widget
fi

export PATH="$HOME/.local/bin:$PATH"
