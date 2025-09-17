#!/bin/bash
# Hyprland + greetd setup script for barebones Arch Linux

set -e

# Update system
sudo pacman -Syu --needed --noconfirm

# Enable parallel downloads
sudo sed -i 's/^#ParallelDownloads/ParallelDownloads/' /etc/pacman.conf

# Essentials
sudo pacman -S --needed --noconfirm \
    base-devel git wget curl unzip \
    neovim htop zip unzip p7zip \
    networkmanager

sudo systemctl enable --now NetworkManager

# Hyprland + tools
sudo pacman -S --needed --noconfirm \
    hyprland xdg-desktop-portal-hyprland \
    waybar rofi wofi \
    alacritty kitty \
    grim slurp wl-clipboard \
    pavucontrol pipewire pipewire-pulse wireplumber \
    polkit-gnome \
    thunar gvfs \
    firefox

# Fonts
sudo pacman -S --needed --noconfirm \
    ttf-dejavu ttf-liberation noto-fonts noto-fonts-emoji

# Login manager (greetd + tuigreet)
sudo pacman -S --needed --noconfirm greetd tuigreet

# Configure greetd
sudo tee /etc/greetd/config.toml > /dev/null << 'EOF'
[terminal]
vt = 1

[default_session]
command = "tuigreet --time --remember --cmd Hyprland"
user = "greeter"
EOF

# Create config dirs
mkdir -p ~/.config/{hypr,waybar,wofi}

# Minimal Hyprland config
cat > ~/.config/hypr/hyprland.conf << 'EOF'
monitor=,preferred,auto,1
exec-once = waybar &
exec-once = nm-applet &
exec-once = pavucontrol &
bind = SUPER,Return,exec,alacritty
bind = SUPER,D,exec,wofi --show drun
EOF

# Waybar config
cat > ~/.config/waybar/config << 'EOF'
{
  "layer": "top",
  "position": "top",
  "modules-left": ["clock", "network", "pulseaudio", "battery"]
}
EOF

# Enable greetd
sudo systemctl enable greetd

echo
echo "======================================================="
echo "✅ Hyprland with greetd installed!"
echo
echo "On reboot, you’ll see a TUI login (tuigreet)."
echo "After logging in, Hyprland will launch automatically."
echo "======================================================="
