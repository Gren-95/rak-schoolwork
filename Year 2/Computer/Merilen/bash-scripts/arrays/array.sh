#!/bin/bash

while read line
do 
  myarr[$index]=$line
  index=$(($index+1))
done < andmed.txt
echo "${myarr[2]}" "${myarr[3]}" "${myarr[4]}" "${myarr[5]}" > synnikuupaev.txt
cat synnikuupaev.txt
