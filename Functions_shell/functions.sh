#!/bin/bash

greet() {
 echo "Hello $1"
}

add_num () {
 	a=5
 	b=6
	sum=$(( a + b ))
 	echo "addition of number is $sum"
}

greet $1

add_num
