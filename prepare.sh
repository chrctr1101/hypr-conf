#!/bin/sh 

GREEN='\033[0;32m'
RED='\033[;31m'
YELLOW='\033[1;33m'
NC='\033[0m'
CYAN='\033[0;36m'

WAY=$(pwd)

LOG=$(logname)

if [[ -d /run/systemd/system ]]; then
	INIT="systemd"
elif [[ -d /run/openrc ]]; then
	INIT="openrc"
else
	echo "Current init-system is not supported for now"
	exit 1
fi

echo -e "\n${GREEN} Start script${NC}"
sleep 0.5s
echo "Found init system -- $INIT"

sleep 1.5s;

for PKG in "kitty" "vim" "nano" "man" "hyprland" "uwsm" "waybar" "awww" "hyprlock" "fastfetch" "cmake" "git" "qt6" "wofi" "nwg-look" "firefox" "fish" "wlogout" "sddm" "pipewire" "pipewire-jack" "pipewire-pulse" "wireplumber"; do
	if command -v ${PKG} &>/dev/null; then
		echo -e "${GREEN} ${PKG} is installed${NC}"
		sleep 0.5s
	else
		echo -e "${YELLOW} ${PKG} is not installed. Install...${NC}"
		sleep 0.5s
		if [[ $PKG = "sddm" && $INIT = "systemd" ]]; then
		    	sudo pacman -S $PKG --noconfirm
		elif [[ $PKG = "sddm" && $INIT = "openrc" ]]; then
			sudo pacman -S sddm-openrc
		elif [[ $PKG != "sddm" ]]; then
			sudo pacman -S $PKG --noconfirm
		fi
	fi
done

echo -e "${CYAN} (Re)installing fonts${NC}"
sleep 1s

sudo pacman -S ttf-font-awesome otf-font-awesome ttf-jetbrains-mono noto-fonts noto-fonts-emoji 
