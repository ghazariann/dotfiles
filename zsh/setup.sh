echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
echo 'exec zsh' >> ~/.bashrc

git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

zsh
cp ./zsh/.custom.zsh ~/.zshrc
source ~/.zshrc