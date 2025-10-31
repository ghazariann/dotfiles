export editor='code'   # Ensure editor is set correctly

alias linus='cd ~/dev/linus'

# Use functions instead of aliases for commands with variables
z() { $editor ~/.zshrc; }
sz() { source ~/.zshrc; }

t() { $editor ~/.tmux.conf; }
st() { tmux source-file ~/.tmux.conf; }