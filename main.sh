#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

bash "$SCRIPT_DIR/sudo-installs.sh"

chmod +x "$SCRIPT_DIR/zsh/setup.sh"
bash "$SCRIPT_DIR/zsh/setup.sh"

chmod +x "$SCRIPT_DIR/tmux/setup.sh"
bash "$SCRIPT_DIR/tmux/setup.sh"