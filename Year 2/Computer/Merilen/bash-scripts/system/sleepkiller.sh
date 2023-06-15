#!/bin/bash

if [ $# -lt 2 ]
then
        # This part prints process ID for sleep
        pidu=$(pidof sleep)
        #$pidu
        bash sleepkiller.sh 9 "$pidu"
        # ps -aux | grep sleep | grep ghost | awk  '{print $2}'
       # echo "sudo ./thing.sh 9 PID"
        #echo "Usage : $0 Signalnumber PID"
        exit
fi
case "$1" in
1)  echo "Sending SIGHUP signal"
    kill -SIGHUP "$2"
    ;;
2)  echo  "Sending SIGINT signal"
    kill -SIGINT "$2"
    ;;
3)  echo  "Sending SIGQUIT signal"
    kill -SIGQUIT "$2"
    ;;
9) echo  "Sending SIGKILL signal"
   kill -SIGKILL "$2"
   ;;
*) echo "Signal number $1 is not processed"
   ;;
esac

## USE
## sudo ./thing.sh 9 4191
