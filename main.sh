#!/bin/bash

cd "$(dirname "$0")/zsh" && chmod +x ./setup.sh && ./setup.sh || exit 1
cd "$(dirname "$0")/tmux" && chmod +x ./setup.sh && ./setup.sh || exit 1