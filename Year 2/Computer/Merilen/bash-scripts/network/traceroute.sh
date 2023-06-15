#!/bin/bash

traceroute google.com > network.text
#kontroll=$(echo $?)
if echo $? -eq 0 
then
echo "Traceroute tehtud"
else
echo "Traceroute error"
fi
cat network.text