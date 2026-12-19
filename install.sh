#!/bin/sh

RED='\033[38;5;196m'
ORANGE='\033[38;5;208m'
GREEN='\033[0;032m'
BLUE='\033[38;5;117m'
NC='\033[0m'

if [[ -d /run/systemd/system  ]]; then
	INIT="systemd"
elif [[ -d /run/openrc ]]; then
	INIT="openrc"
else
	echo "${RED}Current init-system is not supported for now${NC}"
	exit 1
fi

echo "Found init-system $INIT"

sleep 1.5s


for PKG in "fastfetch" "kitty" "fish" "hypr" "wlogout" "waybar" "wofi"; do
    cp -r packages/$PKG ~/.config/ && echo -e "$GREEN$PKG is copied to your config directory${NC}" || echo -e "${RED}Error in copying $PKG to your config directory${NC}"
done

sleep 1s
echo -e "${BLUE}Now we will change new shell (fish)\nEnter your password and then \"/bin/fish\"${NC}"
sleep 1s
chsh

mkdir -p ~/Pictures
cp -r packages/wallpapers/ ~/Pictures && echo -e "${GREEN}Wallpapers is copied to your home directory${NC}" || echo -e "${RED}Error in copying wallpapers/${NC}"

echo -e "${ORANGE}Warning! Trying to copy sddm directory to your usr/share/ folder\nand sddm.conf to /etc${NC}"
sudo cp -r packages/sddm/ /usr/share

if [[ -d /usr/share/sddm ]]; then
	echo -e "${NC}sddm/ to /usr/share/ ${GREEN}Done${NC}"
else
	echo -e "${RED}Error in copying sddm/ to /usr/share${NC}"
fi

sudo cp packages/sddm.conf /etc 

if [[ -f /etc/sddm.conf ]]; then
	echo -e "${NC}sddm.conf to /etc ${GREEN}Done${NC}"
else
	echo -e "${RED}Error in copying sddm.conf to /etc${NC}"
fi

sleep 1s

echo -e "${ORANGE}Warning! Trying to copy wayland-sessions to your /usr/share/ folder${NC}"
sudo cp -r packages/wayland-sessions/ /usr/share/

if [[ ! -d /usr/share/wayland-sessions ]]; then
	echo -e "${RED}Error in copying wayland-sessions/${NC}"
fi

sleep 1s

echo -e "${ORANGE}Warning! Trying to enable sddm service${NC}"
sleep 1s

if [[ $INIT = "systemd" ]]; then
	sudo systemctl enable sddm --now 2>/dev/null || echo -e "${RED}Error in seting to autostart sddm.service"
elif [[ $INIT = "openrc" ]]; then
	sudo rc-update add sddm default || echo -e "${RED}Error in seting to autostart sddm.service"
	sudo rc-service sddm start || echo -e "${RED}Error in launching sddm.service"
fi

if [[ $INIT = "openrc" ]]; then
	echo "$ORANGE Warning! Adding pipewire to rc-service$NC"
	sleep 1s
	mkdir -p ~/.config/rc/init.d
	cp ~/hypr-conf/packages/rc/pipewire ~/.config/rc/init.d
	cp ~/hypr-conf/packages/rc/pipewire-pulse ~/.config/rc/init.d
	cp ~/hypr-conf/packages/rc/wireplumber ~/.config/rc/init.d

	chmod +x ~/.config/rc/init.d/*

	rc-ipdate --user add pipewire default
	rc-update --user add pipewire-pulse default
	rc-update --user add wireplumber default
fi

echo -e "${ORANGE}Warning! Install sddm theme${NC}"
cd /usr/share/sddm/themes/SilentSDDM-1.5.0/
./install.sh
cd /usr/share/sddm/faces
w="$(whoami)"
sudo mv /usr/share/sddm/faces/chrctr.face.icon ${w}.face.icon
sleep 1s

read -r -n 1 -p "Do you want to install yay for hyprshot and wlogout? Warning! Using yay you must be sure that packages are safety [Y/n] " key
if [[ "$key" =~ [nN] ]]; then
	echo
	echo -e "${BLUE}Skiping yay installation${NC}"
	sleep 0.5s
else
	cd ~/
	echo
	echo -e "${ORANGE}Cloning yay repository from AUR${NC}"
	git clone https://aur.archlinux.org/yay.git || echo -e "${RED}Error in cloning from remote repository${NC}" && break
	echo -e "${ORANGE}Trying to build yay. You should to enter password sometimes${NC}"
	sleep 1s
	cd yay/ && makepkg -si || echo -e "${RED}Error in building yay${NC}"
	cd ~
	if [[ -d ~/yay/ ]]; then
		echo -e "${ORANGE}Installing hyprshot${NC}"
		sleep 1s
		yay -S hyprshot || echo -e "${RED}Error in installing hyprshot${NC}"
		yay -S wlogout || echo -e "${RED}Error in installing wlogout${NC}"
	fi
fi	

echo -e "${ORANGE}Seting up GTK theme${NC}"

cd ~/
git clone https://github.com/vinceliuice/Graphite-gtk-theme.git
cd Graphite-gtk-theme
./install.sh

if [[ $INIT = "systemd" ]]; then
	sudo systemctl reboot
elif [[ $INIT = "openrc" ]]; then
	sudo openrc-shutdown -r now
fi
