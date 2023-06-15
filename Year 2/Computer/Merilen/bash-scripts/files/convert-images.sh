#!/bin/bash

#if [ $# -lt 2 ]
#then
#        echo "Usage : $0 Signalnumber PID"
#        exit
#fi
case "$1" in
1)  echo "jpg 2 png"
    find . -name "*.jpg" -exec mogrify -format png {} \;
    ;;
2)  echo  "png 2 jpg"
    mogrify -format jpg *.png
    ;;
#3)  echo  "Sending SIGQUIT signal"
#    kill -SIGQUIT "$2"
 #   ;;
#9) echo  "Sending SIGKILL signal"
 #  kill -SIGKILL "$2"
  # ;;
*) echo "Wrong option"
   ;;
esac

