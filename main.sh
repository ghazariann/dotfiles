#!/bin/bash

cd "$(dirname "$0")/zsh" && ./setup.sh || exit 1
cd "$(dirname "$0")/tmux" && ./setup.sh || exit 1