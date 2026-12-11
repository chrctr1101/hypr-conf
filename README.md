# hypr-conf
My personal Hyprland configuration.

For now is avaliable:
 - Arch (systemd init)
 - Artix (OpenRC init)


#####################
$ REQUIRED PACKAGES $
#####################

For good experience you need to get on your PC:
 - waybar -- (bar with time, CPU, RAM, etc.)
 - hyprlock -- (for locking your device)
 - fastfetch -- (beautiful ASCII picture in terminal)
 - kitty -- (terminal)
 - wlogout -- (logout menu)
 - wofi -- (launcher)
 - git -- (work with GitHub)
 - firefox -- (browser)
 - awww -- (wallpaper)
 - fish -- (shell)

Also for right display you need to get next fonts:
 - JetBrains Mono
 - Noto Fonts / Noto Fonts Emoji
 - Font Awesome



##############
$ HOW TO USE $
##############

Launch 'prepare.sh' as root (sudo ./prepare.sh). This script will download on your PC all required packages. If you are already installed all this packages, script reinstall it again.

Next you need to copy desired folder to your config directory.
If you so lazy, you can launch 'install.sh' and script will take care of everything



###########
$ WARNING $
###########

If you are already have any settings in your /hyprland.lua file they will be erased and replaced. Create an copy of your configuration to save them else you can lost your data. 
