#!/bin/bash

#Cleaning up logs older than 30 days
log_cleanup(){
        echo "Running Cleanup On Older Logs - 30 days"
        if [[ -d "/home/ghost/Music/" ]]                                                        #Cleaning from this directory
        then
                find -name "*.log" -type f -mtime +30 -delete                          #find the files and delete them
                echo "Cleanup Completed"
        else
                echo "Directory path wrong... Cleanup has not happened..."      #If path wrong exit doing nothing
                return 1
        fi
}


#echoing logcleanup exit state
log_cleanup
echo "Exit status of log_cleanup function is ==> $?"
