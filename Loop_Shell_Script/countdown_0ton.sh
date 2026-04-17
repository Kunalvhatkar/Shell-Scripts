#!/bin/bash
#
<<comment
Shell script for get user input as starting and ending nuber and itterate number using while loop
comment


read -p "Enter a number :" number
read -p "Enter a number start the countdown :" count
while [ $count -le $number ]
do
	echo $count
	count=$((count + 1))
	
done

echo "Done!"
