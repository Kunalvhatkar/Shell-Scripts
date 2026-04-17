#!/bin/bash

SERVICE="nginx"

read -p "Do you want to check $SERVICE status?(y/n) : " choice

if [ "$choice" = "y" ] || [ "$choice" = "Y" ]
then 
	echo "Checking status of $SERVICE..."

	systemctl status $SERVICE &>/dev/null;

	if systemctl is-active &>/dev/null $SERVICE
	then
		echo "Result: $SERVICE is ACTIVE"

	else
		echo "Result: $SERVICE is NOT ACTIVE"
	fi

elif [ "$choice" = "n" ] || [ "$choice" = "N" ]
then
	echo "skipped."
	exit 1
fi
