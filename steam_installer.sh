#!/usr/bin/env bash

steam_installed=/usr/bin/steam

if which steam $steam_installed
then
	echo "Steam is installed on this machine"
else
	echo "Steam is not on this machine. Preparing to install ..."
	sleep 3

	sudo apt update
	sudo apt install wget -y
	wget https://cdn.fastly.steamstatic.com/client/installer/steam.deb
	sudo apt install ./steam.deb

	echo "Steam is now installed!"
fi
