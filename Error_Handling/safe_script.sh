#!/bin/bash


set -e

mkdir /tmp/devops-test || { echo "Directory allready exixts" ; exit 1; }

cd /tmp/devops-test || { echo "failed to enter directory" ; exit 1; }

for file in {1..5}
do	
	touch /tmp/devops-test/file$file.txt
	
done

ls /tmp/devops-test/
