#!/usr/bin/env bash
USER_ID=$(id -u)

if [[ "$USER_ID" -ne 0 ]]; then
	echo "Error: This script must be run as root. Exiting..."
	exit 1
fi
echo "Welcome, Administrator!"
