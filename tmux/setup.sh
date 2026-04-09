#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# tmux plugin manager and plugins
[ ! -d "$HOME/.tmux/plugins/tpm" ] && \
    git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

[ ! -d "$HOME/.tmux/plugins/tmux-resurrect" ] && \
    git clone https://github.com/tmux-plugins/tmux-resurrect ~/.tmux/plugins/tmux-resurrect

[ ! -d "$HOME/.tmux/plugins/tmux-continuum" ] && \
    git clone https://github.com/tmux-plugins/tmux-continuum ~/.tmux/plugins/tmux-continuum

cp "$SCRIPT_DIR/tmux.conf" ~/.tmux.conf

echo "tmux setup done."
