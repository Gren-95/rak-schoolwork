#!/bin/bash

echo "Sisesta nimi"
read -r nimi
tervitus="Tere, ${nimi^}"
echo "$tervitus"