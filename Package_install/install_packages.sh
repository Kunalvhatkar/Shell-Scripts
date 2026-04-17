#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root (use sudo)"
    exit 1
fi

packages=("nginx" "curl" "wget")

for package in "${packages[@]}"
do
	
   echo "Checking $package"
	if dpkg -s "$package" >/dev/null 2>&1
	then
		echo "$package is installed"
	else
		echo "$package is not installed."
	        apt install -y "$package"
		echo "$package installation complete"
	fi


done


