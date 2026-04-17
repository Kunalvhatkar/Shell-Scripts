#!/bin/bash

if [ $# -eq 0 ]
then
	echo "Please enter your name as argument "Usage : ./greet.sh yourname""
else
	echo "Heloo!! $1"
fi

