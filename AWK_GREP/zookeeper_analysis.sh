#!/bin/bash

#check total line number of zookeeper.log file
#wc -l zookeeper.log

#read first 5 lines
#echo "first 5 lines -->"
#head -5 zookeeper.log

#read last 5 lines
#echo "last 5 lines -->"
#tail -5 zookeeper.log

#read column wise using awk
#echo "<----read first column using awk---->"
#awk {'print $1'} zookeeper.log

#read first column first five lines using awk
#echo "read first column first five lines"
#awk {'print $1'} zookeeper.log | head -5

#print 5 lines with warning message
#echo "print first column with warning message using head command"
#awk {'print $1,$2,$7,$8,$9'} zookeeper.log | head -5

#read fist five line without using head command
#echo "print first five lines without using head command "
#awk 'NR<=5 {print $1,$2,$7,$8,$9}' zookeeper.log

#read 5 to 15 row
#echo "print 5 to 15 lines"
#awk 'NR>=5&&NR<=15 {print $1,$2,$7,$8,$9}' zookeeper.log 

#read only specifi date 
#echo "print specific date "
#awk '$1=="2015-07-29" {print $1,$2,$7,$8,$9}' zookeeper.log

#read date to date
echo "print 2015-07-29 to 2015-08-24"
awk '$1>="2015-07-29"&&$1<="2015-08-24" {print $1}' zookeeper.log | wc -l

