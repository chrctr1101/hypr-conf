#!/bin/sh

RED='\033[38;5;196m'
ORANGE='\033[38;5;208m'
GREEN='\033[0;032m'
BLUE='\033[0;034m'
NC='\033[0m'

if [[ -d /run/systemd/system  ]]; then
	INIT="systemd"
elif [[ -d /run/openrc ]]; then
	INIT="openrc"
else
	echo "Current init-system is not supported for now"
	exit 1
fi

echo "Found init-system $INIT"

sleep 1.5s

cd ./packages/

for PKG in "fastfetch" "kitty" "fish" "hypr" "wlogout" "waybar"; do
    cp -r $PKG ~/.config/
    echo -e "$GREEN$PKG is copied to your config directory${NC}"
done

sleep 1s
echo -e "${BLUE}Now we will change new shell (fish)\nEnter your password and then \"/bin/fish\"${NC}"
sleep 1s
chsh

cp -r wallpapers/ ~/
echo -e "${GREEN}Wallpapers is copied to your home directory${NC}"

echo -e "${ORANGE}Warning! Trying to copy sddm directory to your usr/share/ folder\nand sddm.conf to /etc${NC}"
sudo cp -r sddm/ /usr/share/
sudo cp sddm.conf /etc
sleep 1s

echo -e "${ORANGE}Warning! Trying to copy wayland-sessions to your /usr/share/ folder${NC}"
sudo cp -r wayland-sessions/ /usr/share/
sleep 1s

echo -e "${ORANGE}Warning! Trying to enable services${NC}"
sleep 1s

if [[ $INIT = "systemd" ]]; then
	sudo systemctl enable sddm --now
elif [[ $INIT = "openrc" ]]; then
	sudo rc-update add sddm default
	sudo rc-service sddm start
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
/usr/share/sddm/themes/SilentSDDM-1.5.0/install.sh
cd /usr/share/sddm/faces
w=whoami
sudo mv /usr/share/sddm/faces/chrctr.face.icon ${w}.face.icon
sleep 1s
echo -e "${GREEN}All is done! Your system will reboot now!"
sleep 1s


if [[ $INIT = "systemd" ]]; then
	sudo systemctl reboot
elif [[ $INIT = "openrc" ]]; then
	sudo openrc-shutdown -r now
fi
