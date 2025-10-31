#!/bin/bash

# Stop script on error
set -e

echo "🔹 Step 1: Updating package lists..."
sudo apt update -y

# fzf 

echo "🔹 Step 2: Installing required packages..."
sudo apt install -y zsh git tmux 

echo "🔹 Step 3: Setting Zsh as the default shell..."
chsh -s $(which zsh)

echo "🔹 Step 4: Installing zsh-autosuggestions..."
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Backup existing config files if they exist
backup_file() {
    if [ -f "$1" ]; then
        echo "🔹 Backing up existing $1 to $1.bak"
        mv "$1" "$1.bak"
    fi
}

# Backup and copy Zsh configurations
echo "🔹 Step 5: Configuring Zsh..."
backup_file ~/.zshrc
backup_file ~/.config/zsh/custom.zsh
backup_file ~/.config/zsh/aliases.zsh

mkdir -p ~/.config/zsh
cp ./zsh/.zshrc ~/.zshrc
cp ./zsh/custom.zsh ~/.config/zsh/custom.zsh
cp ./zsh/aliases.zsh ~/.config/zsh/aliases.zsh


git clone https://github.com/tmux-plugins/tmux-resurrect ~/.tmux/plugins/tmux-resurrect
git clone https://github.com/tmux-plugins/tmux-continuum ~/.tmux/plugins/tmux-continuum
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# Backup and copy Tmux configurations
echo "🔹 Step 6: Configuring Tmux..."
backup_file ~/.tmux.conf
cp ./tmux/.tmux.conf ~/.tmux.conf

# FZF

git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

