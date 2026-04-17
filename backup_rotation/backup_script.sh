#!/bin/bash

<<ussage
backup of directory "data" five text file in this directory backup in backup directory
Usage : 
./backup.sh <path of source> <path to backup directory>
ussage

display_usage () {
   echo " Usage : ./backup.sh <path of source> <path to backup directory>"

}

source_dir=$1
backup_dir=$2
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')

create_backup () {
	#copy compressed file to destination directory

	zip -r "${backup_dir}/backup_${timestamp}.zip" "${source_dir}" >/dev/null 2>&1

    if [ $? -eq 0 ]
    then
	echo "backup generated successfully for ${timestamp}"
    fi
}

perform_rotation() {
 	
	backup=($(ls -t "${backup_dir}/backup_"*.zip 2>/dev/null))
	#echo "${backup[@]}" (${backup[@]} use for print array)
	
 	if [ "${#backup[@]}" -gt 5 ]
       	then
		echo "performing rotation for 5 days"

		backup_to_remove=("${backup[@]:5}")
		echo "${backup_to_remove[@]}"

		for backup in "${backup_to_remove[@]}";
		do
			rm -f ${backup}
		done
	fi
}

if [ $# -eq 0 ]
then 
	display_usage
fi

create_backup

perform_rotation
