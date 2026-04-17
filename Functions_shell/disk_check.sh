#!/bin/bash

check_disk() {
 	echo "______________________Disk usage of system___________________"
	df -h
}

check_memory() {
	echo "______________Memory usage of system________________"
	free -h
}

echo "<----Checking  System----> "

check_disk
echo " ================================================================================= "
check_memory

echo "<----system check completed---->"
