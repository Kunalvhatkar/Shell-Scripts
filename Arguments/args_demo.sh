#!/bin/bash
<<Notice
Create Shell Script that shows total number of argument pass for script
print all Arguments 
print Shell Script Name
Notice

echo "Total number of arguments: $#"

if [ $# -gt 0 ]
then
echo "All Arguments : $@"
echo "All Arguments in seperate line : $*"
else 
	echo "Pass Arguments for script"
fi

echo "Script Name : $0"
