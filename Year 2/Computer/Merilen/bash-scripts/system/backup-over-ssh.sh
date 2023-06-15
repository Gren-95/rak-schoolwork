#!/bin/bash

# What to backup. 
backup_files="/home/efe"

# Where to backup to.
dest="/home/meelis/ftp/files"

# Create archive filename.
day=$(date +%d)
time=$(date +%H-%M)
#file=$(file)
archive_file="$day-$time.tgz"

# Print start status message.
echo "Backing up $backup_files to $dest/$archive_file"
date
echo

# Backup the files using tar.
tar zcvf - /home/efe/ | \
 sshpass -p "123" ssh -o StrictHostKeyChecking=no meelis@192.168.88.46 'cat > /home/meelis/ftp/files/'$archive_file'.tar.gz'
# Print end status message.
echo
echo "Backup finished"
date


sudo rsync -avzh sshpass -p "123" | ssh -o StrictKeyChecking=no sysadmin@192.168.88.28:/home/efem/ftp/files/efem.tar.gz /home/sysadmin/bak/
