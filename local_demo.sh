#!/bin/bash

echo "_______Different types of varible Define_______"

regular=Kunal

echo "<<___________regular variable pass in script____________>>"

echo "$regular is the main variable define in script"

echo "<<---------------------------------------------------------------------------------------------->>"

echo "<<______Variable pass as a first argument in run shell script______>>"

echo "$1 is variable that pass as a argument for run script"

echo "<<---------------------------------------------------------------------------------------------->>"

local_variable (){

	local=local_variable

		echo "______This is a local variable of function this variable define in function______"

		echo "$local this is local variable of function"
}

function_call_variable () {
    
    echo "______this varible define at function call______" 
    
    echo "$1 This function call at function call"
}

local_variable

echo "<<-------------------------------------------------------------------------------------------------->>"
#call function and pass variable
function_call_variable call_variable
