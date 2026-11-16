#!/bin/bash

sudo apt update && sudo apt upgrade
sudo apt install -y flatpak > /dev/null 2>&1
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub io.github.kolunmi.Bazaar

echo "INSTALANDO APT"

sudo apt install -y nmap > /dev/null 2>&1
sudo apt install -y btop > /dev/null 2>&1
sudo apt install -y neofetch > /dev/null 2>&1
sudo apt install -y wireshark > /dev/null 2>&1
sudo apt install -y dig > /dev/null 2>&1

echo "INSTALANDO FLATPAK"

flatpak install flathub com.spotify.Client
flatpak install flathub com.visualstudio.code
flatpak install flathub com.discordapp.Discord
flatpak install flathub com.obsproject.Studio
flatpak install flathub com.stremio.Stremio
flatpak install --user flathub org.keepassxc.KeePassXC
flatpak install flathub md.obsidian.Obsidian

echo "INSTALANDO O PROTON"

wget -q https://repo.protonvpn.com/debian/dists/stable/main/binary-all/protonvpn-stable-release_1.0.10_all.deb
sudo dpkg -i ./protonvpn-stable-release_1.0.10_all.deb && sudo apt update
sudo apt install proton-vpn-gnome-desktop