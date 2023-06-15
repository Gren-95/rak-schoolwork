#!/bin/bash

COUNT=0
while [ "$COUNT" -ge 0 ]; do
    echo "$COUNT"
    COUNT=$((COUNT+2))
    if [ "$COUNT" -ge 11 ]; then
    break
    fi
done