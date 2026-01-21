#!/usr/bin/env bash

#This script extract the ip addresses that tried to ssh login into the server and failed
LOG_FILE="/var/log/secure"

#Extract the ip address

if [[ ! -f "$LOG_FILE" ]]; then
	echo "Log file doesn't exist. Exiting..."
	exit 1
else
	sudo grep -iE "Failed (password|publickey)" $LOG_FILE | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}'
fi
