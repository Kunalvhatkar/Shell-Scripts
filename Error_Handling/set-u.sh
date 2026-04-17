#!/bin/bash

<<usage
"set -u" use for its stop script if veriable is not declared
If you use a variable that is not declared → script stops
"set -u" output= unbound variable
withou set -u it prints empty 
usage

set -u

echo $name
