#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# zsh-autosuggestions
if [ ! -d "$HOME/.zsh/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
fi

# fzf (non-interactive)
if [ ! -d "$HOME/.fzf" ]; then
    git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
    ~/.fzf/install --all --no-bash --no-fish
fi

# copy .zshrc
cp "$SCRIPT_DIR/.zshrc" ~/.zshrc

# add PATH and zsh launch to .bashrc if not already present
grep -qxF 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc || \
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

if ! grep -q 'exec zsh' ~/.bashrc; then
    cat >> ~/.bashrc << 'EOF'

# Switch to zsh if available (for servers where zsh is not the default shell).
# Guard conditions:
#   [ -z "$ZSH_VERSION" ]              — not already running zsh
#   [ -t 1 ]                           — interactive terminal only (skips CI/scripts)
#   command -v zsh >/dev/null 2>&1     — zsh is installed on this machine
if [ -z "$ZSH_VERSION" ] && [ -t 1 ] && command -v zsh >/dev/null 2>&1; then
    exec zsh
fi
EOF
fi

echo "zsh setup done. Re-open your terminal to start zsh."
