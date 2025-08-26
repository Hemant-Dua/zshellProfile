#!/bin/bash
# ==============================
# Supercharged Zsh + P10k Setup
# ==============================

# Update system
sudo apt update && sudo apt upgrade -y

# Install essentials
sudo apt install -y zsh git curl wget fonts-powerline

# Install Oh My Zsh if not installed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Install Powerlevel10k theme if not installed
if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]; then
    echo "Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
fi

# Symlink your repo configs
REPO_DIR="$HOME/zshellProfile"

ln -sf "$REPO_DIR/.zshrc" "$HOME/.zshrc"
ln -sf "$REPO_DIR/.p10k.zsh" "$HOME/.p10k.zsh"

# Optional: set Zsh as default shell
chsh -s $(which zsh)

echo "Setup complete! Restart terminal or run 'zsh' to apply."
