#!/bin/bash

sudo nmap -sP 192.168.10.0/24 | awk '/Nmap scan report for/{printf $5;}/MAC Address:/{print " => "$3;}' | sort