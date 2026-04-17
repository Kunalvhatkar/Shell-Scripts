#!/bin/bash
<<Notice
In this Script create a user taking a username as argument 
check user is exist or not 
argument not given shows Message and example how to use

Notice
User_create () {
        user_name=$1 

	if [ $# -eq 0 ]
	then 
		echo "Please Enter Username as a argument ex : ./User_create.sh <UserName>"
		exit 1
	elif
			id "$1" &>/dev/null
	then 
		echo "This user name already exist try another user name"
		exit 1
	else
		sudo useradd -m $1
		echo "User $1 Create Successfully"
	fi	


}

User_create $1
