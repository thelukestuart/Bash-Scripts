#!/bin/bash

release_file=/etc/os-release

if grep -q "Debian" $release_file
then
	apt install sudo -y
	echo "sudo has been install"
	sudo adduser ansible
	echo "Ansible user has been created"
	sudo usermod -aG sudo ansible
	echo "Ansible has been added to sudoers group"

else
	echo "Error occued. Ansible account not created."
fi
