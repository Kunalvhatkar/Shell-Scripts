#!/bin/bash

read -p "Enter a number : " Num

echo "Your Number is $Num"

if [ "$Num" == 0 ]
then 
	echo "your Number is Zero"

elif [ "$Num" -gt 0 ]
then
	echo "your Number is Positive"

else 
	echo "your Number is Negative"	
fi
