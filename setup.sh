#!/bin/bash 

set -euo pipefail

echo "+++++++++++++++++++++++++++++++++++++++"
echo "this is my setup for cucustomize sway  "
echo "this is script for install my thems &  "
echo "app for sway by tmme hacker and green  "
echo "+++++++++++++++++++++++++++++++++++++++"

sudo apt update &&\
	apt upgrade &&\
	&& sudo apt install -y sway swaybg xwayland dbus-user-session \
	gnome-terminal wofi pipewire pipewire-pulse pipewire-alsa \
	wireplumber pulseaudio-utils network-manager brightnessctl \
	grim slurp wl-clipboard fonts-vazirmatn fonts-jetbrains-mono lxpolkit

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config/sway" "$HOME/.config/xkb/symbols" "$HOME/Pictures"
cp "$SCRIPT_DIR/.config/sway/config" "$HOME/.config/sway/config"
cp "$SCRIPT_DIR/.config/xkb/symbols/ir_en" "$HOME/.config/xkb/symbols/ir_en"
