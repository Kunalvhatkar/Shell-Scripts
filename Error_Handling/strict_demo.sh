#!/bin/bash
<<ussage
"set -e" --> stop script when any error 
"set -u" --> stop script any undefined variable find
"set -o pipefail" --> return a failure status if any command in the pipeline fails, not just the last command. 

ussage
# Enable strict mode
set -e
set -u
set -o pipefail

echo "Strict mode enabled"

echo "-----------------------------"
echo "1. Testing undefined variable (set -u)"
echo "Value of MY_VAR is: $MY_VAR"


echo "-----------------------------"
echo "2. Testing command failure (set -e)"
echo "Trying to list non-existing directory"
ls /new_directory


echo "-----------------------------"
echo "3. Testing pipe failure (set -o pipefail)"
echo "Searching text in non-existing file"
cat missingfile.txt | echo "hello world"


echo "Script completed"
