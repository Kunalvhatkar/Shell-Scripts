#!/bin/bash

<<comment
shell script that get a number from user and itterate number using while loop
comment

read -p "Enter a number : " number

while [ $number -ge 0 ]
do
  echo "$number"
  number=$((number - 1))
done

echo "Done!"

