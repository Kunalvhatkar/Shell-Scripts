#!/bin/bash

set -euo pipefail

host_os_info (){
echo "system hostname is: " 
		echo $HOSTNAME
echo "Operating System Info : "
     cat /etc/os-release | awk 'NR==1 || NR==2 || NR==4' 
}

System_uptime () {
	
	 echo "Uptime of system : "
	 uptime  
}

System_Disk_Usage (){

	echo "Disk Usage and Available Disk"
	df -h

}

System_Memory_Usage () {
  echo "Memory Uasge of System: "
    free -h
}

CPU_consuming_process () {
echo "Top 5 CPU Consuming process"
ps -aux --sort=-%cpu | awk 'NR>=2&&NR<=6 {print $1,$2,$4}'
}

Top_5_Disk_Usage () {
        echo "Top 5 Disk Usage"
        sudo du -ah / 2>/dev/null | sort -rh | head -n 5
}


#Main Function call
host_os_info
echo "============================="
System_uptime
echo "============================="
System_Disk_Usage
echo "============================="
System_Memory_Usage
echo "============================="
CPU_consuming_process
echo "============================="
Top_5_Disk_Usage
