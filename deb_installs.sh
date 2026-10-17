#!/usr/bin/env bash

release=/etc/os-release

if grep -q "debian" $release
then
	echo "Debian system detected. Updating and installing packages"
	sleep 3
	yes | sudo apt update && sudo apt upgrade
	echo "System updated. Installing packages ..."
	sleep 3

#Some bacis packages to install

	sudo apt install git -y
	sudo apt install btop -y
	sudo apt install rsync -y
	sudo apt install wget -y
	sudo apt install qbittorrent -y
	sudo apt install fastfetch -y

#Librewolf

	sudo apt install extrepo -y
	sudo extrepo enable librewolf
	sudo extrepo update librewolf
	sudo apt update && sudo apt install librewolf -y

#Spotify

	curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg
	echo "deb https://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list
	sudo apt-get update && sudo apt-get install spotify-client

#Mullvad

	sudo curl -fsSLo /usr/share/keyrings/mullvad-keyring.asc https://repository.mullvad.net/deb/mullvad-keyring.asc
	echo "deb [signed-by=/usr/share/keyrings/mullvad-keyring.asc arch=$( dpkg --print-architecture )] https://repository.mullvad.net/deb/stable stable main" | sudo tee /etc/apt/sources.list.d/mullvad.list
	sudo apt update
	sudo apt install mullvad-vpn

	


	sleep 3
	echo "Packages have been installed"


else
	echo "This is not debian"
fi

