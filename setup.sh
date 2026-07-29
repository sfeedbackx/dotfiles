#!/bin/bash

# Dotfiles Setup Script

echo "Setting up dotfiles..."

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   echo "This script should not be run as root"
   exit 1
fi

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install package based on distribution
install_package() {
    local package=$1
    if command_exists apt; then
        sudo apt install -y "$package"
    elif command_exists pacman; then
        sudo pacman -S --noconfirm "$package"
    elif command_exists dnf; then
        sudo dnf install -y "$package"
    elif command_exists brew; then
        brew install "$package"
    else
        echo "Unsupported package manager. Please install $package manually."
    fi
}

install_packages() {
    local packages=("$@")
    for pkg in "${packages[@]}"; do
        if pacman -Qi "$pkg" >/dev/null 2>&1; then
            echo "  $pkg already installed"
        else
            echo "  Installing $pkg..."
            sudo pacman -S --noconfirm "$pkg"
        fi
    done
}

# ============================================================
# HYPRLAND
# ============================================================
echo ""
echo "Installing Hyprland & core..."

HYPRLAND_PKGS=(
    hyprland
    hyprpaper
    hyprlock
    hypridle
    xdg-desktop-portal-hyprland
    uwsm
)
install_packages "${HYPRLAND_PKGS[@]}"

echo ""
echo "Installing status bar & notifications..."

BAR_PKGS=(
    waybar
    swaync
    wofi
    cliphist
)
install_packages "${BAR_PKGS[@]}"

echo ""
echo "Installing utilities..."

UTIL_PKGS=(
    jq
    slurp
    grim
    hyprshot
    wl-clipboard
    playerctl
    brightnessctl
    xdg-utils
    tesseract
    tesseract-data-eng
    network-manager-applet
    polkit-gnome
)
install_packages "${UTIL_PKGS[@]}"

echo ""
echo "Installing apps..."

APP_PKGS=(
    kitty
    nautilus
    btop
    impala
    bluetui
    wiremix
)
install_packages "${APP_PKGS[@]}"

# ============================================================
# ZSH
# ============================================================
echo ""
echo "Installing ZSH dependencies..."

# Install ZSH if not present
if ! command_exists zsh; then
    echo "Installing ZSH..."
    install_package zsh
fi

# Install Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi


# Install ZSH plugins
echo "Installing ZSH plugins..."

# zsh-autosuggestions
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
fi

# zsh-syntax-highlighting
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
fi

# fast-syntax-highlighting
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/fast-syntax-highlighting" ]; then
    git clone https://github.com/zdharma-continuum/fast-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/fast-syntax-highlighting
fi

# zsh-autocomplete
if [ ! -d "$HOME/.oh-my-zsh/custom/plugins/zsh-autocomplete" ]; then
    git clone https://github.com/marlonrichert/zsh-autocomplete.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autocomplete
fi

echo ""
echo "Setup complete!"
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Reload Hyprland: SUPER + SHIFT + R"
