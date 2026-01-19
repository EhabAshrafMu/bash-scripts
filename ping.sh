#!/usr/bin/env bash

FILENAME="servers.txt"
while IFS= read -r line; do
	# check 1: skip empty lines
	if [[ -z "$line" ]]; then
		continue
	fi
	# check 2: skip files starting with hash
	if [[ "$line" == \#* ]]; then
		echo "Skipping comment: $line"
		continue
	fi
	
	echo "Pinging server: $line"
	ping -c 1 "$line"

	echo "--------------"

done < "$FILENAME"
