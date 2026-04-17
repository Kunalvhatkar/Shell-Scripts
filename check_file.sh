#!/bin/bash
#

read -p "Enter File Name and check file exist or not : " File_name

if [ -f "$File_name" ]
then 
	echo "$File_name This file Exists."

else 
	echo "$File_name file not exists."

fi
