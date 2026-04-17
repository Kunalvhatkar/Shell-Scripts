#!/bin/bash

#print only WARN
#echo "print WARN"
#awk '/WARN/ {print $1,$2,$4}' zookeeper.log

#print WARN on perticullar date
#echo "print WARN on 2015-07-29"
#awk ' /WARN/ && $1=="2015-07-29" {print $1,$4}' zookeeper.log

#print WARN with peritcullar date with error message\
echo "WARN DATE MESSAGE"
awk ' /WARN/ && $1=="2015-07-29" {print $1,$4,$7,$8}' zookeeper.log 

#direct all warn into file july-29-warning-logs.log
awk ' /WARN/ && $1=="2015-07-29" {print $1,$4,$7,$8}' zookeeper.log > july-29-warning-logs.log

