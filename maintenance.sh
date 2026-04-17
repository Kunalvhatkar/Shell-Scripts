#!/bin/bash

LOG_FILE="/var/log/maintenance.log"


log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> $LOG_FILE
}

log "Maintenance script started"


log "Starting log rotation"

bash /home/ubuntu/Shell_scripts/LogRotation/logrotation.sh /var/log/nginx >> $LOG_FILE 2>&1

if [ $? -eq 0 ]; then
    log "Log rotation completed"
else
    log "Log rotation failed"
fi


log "Starting backup"

bash /home/ubuntu/Shell_scripts/server_backup_script/backup.sh /home/ubuntu/Shell_scripts /home/ubuntu/Shell_scripts/Shell_script_backup >> $LOG_FILE 2>&1

if [ $? -eq 0 ]; then
    log "Backup completed"
else
    log "Backup failed"
fi

log "Maintenance script finished"
