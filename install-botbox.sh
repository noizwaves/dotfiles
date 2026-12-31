#!/usr/bin/env bash
set -e

echo "Installing dotfiles for botbox"

sudo pacman -S --needed --noconfirm stow

# remove any defaults
rm -f $HOME/.gitconfig $HOME/.gitconfig_inc_gusto $HOME/.gitignore $HOME/.config/starship.toml $HOME/.zshenv $HOME/.zshrc
rm -f $HOME/.config/mimeapps.list $HOME/.config/powerdevilrc

make all

# ZSH me pls
sudo usermod --shell /usr/bin/zsh $(whoami)
