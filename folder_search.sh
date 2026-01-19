#!/usr/bin/env bash
LOG_DIR="/var/log"
FOUND_FILE=""

#Loop through all files ending with .log

for log_file in "$LOG_DIR"/*.log; do
	echo "Scanning file: $log_file"
	if grep -q "FATAL_ERROR" "$log_file"; then
		echo "Found error in: $log_file"
		FOUND_FILE="$log_file"

		break
	fi
done

if [ -n "$FOUND_FILE" ]; then
	echo "The first corrupted file is: $Found_file"

else
	echo "No corrupted file was found"
fi

