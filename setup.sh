#!/bin/sh
xbps-install -Suv;
#my essential pkgs
xbps-install nano sway rofi flatpak foot fish-shell git wget make kotlin gcc fastfetch gimp pipewire pipewire-pulse wireplumber NetworkManager polkitd elogind dbus autotiling openscad steam-udev-rules swww mpv brightnessctl mesa-dri mesa-vulkan-intel mesa  pavucontrol htop nvtop btop gomuks unzip xz torborwser-launcher;

#add 3rd party librewolf repo
echo 'repository=https://github.com/index-0/librewolf-void/releases/latest/download/' > /etc/xbps.d/20-librewolf.conf;
xbps-install librewolf;

#add flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo;
flatpak install io.github.spacingbat3.webcord com.valvesoftware.Steam; #discord client & steam

#set up pipewire
mkdir -p /etc/pipewire/pipewire.conf.d;
ln -s /usr/share/examples/wireplumber/10-wireplumber.conf /etc/pipewire/pipewire.conf.d/;
#pipewire pulse
mkdir -p /etc/pipewire/pipewire.conf.d;
ln -s /usr/share/examples/pipewire/20-pipewire-pulse.conf /etc/pipewire/pipewire.conf.d/;

#add homeddir sub dirs
mkdir ~/Code ~/Downloads ~/Documents ~/Games ~/Pictures ~/.config;

#enable services
ln -s /etc/sv/elogind /var/service/;
ln -s /etc/sv/dbus /var/service/;
ln -s /etc/sv/dhcpcd /var/service/;
ln -s /etc/sv/NetworkManager /var/service/;

#clone configs repo
cd ~/Code;
git clone https://github.com/niknabno/void-dots;
cd void-dots;
#mv the ones I want
cp -r fish/ foot/ sway/ rofi/ ~/.config/;
#nano syntax highlighting
cp .nanorc ~/
#extra syntax highlighting
cp kotlin.nanorc openscad.nanorc /usr/share/nano

#set animated bg
cp cat.gif ~/Pictures;
swww img ~/Pictures/cat.gif;

