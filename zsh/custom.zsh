
# Customize Zsh prompt to show user, host, and path with $
export PS1="%F{green}%n@%m%F{white}:%F{blue}%~%F{white}$( [[ $EUID -eq 0 ]] && echo '# ' || echo '$ ' )%f"

# zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey '^I' autosuggest-accept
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