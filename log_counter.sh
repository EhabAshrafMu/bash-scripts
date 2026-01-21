#!/usr/bin/env bash
#This script reads a log file line by line, and puts the data in an associative array where the log type is the key and the value is how often this log type occurs.
#e.g ERROR: 2, WARN: 3
#We have our log file defined here
LOG_FILE="app.log"

#First, we make sure the log file exists
if [[ ! -f "$LOG_FILE" ]]; then
	echo "Error: log file not found: $LOG_FILE"
	exit 1
fi

#We have our counter array defined here
declare -A error_counts

#Second, we read the file line by line
while IFS= read -r line; do

	#We here extract the first word of the log line (the log type: ERROR, INFO...etc) and we will use it as the key in the associative array.
	log_type=$(echo "$line" | awk -F: '{print $1}')

	#Make sure we skip empty lines
	if [[ -z "$log_type" ]]; then
		continue
	fi

	#We increment the counter for this log type
	error_counts["$log_type"]=$(( ${error_counts["$log_type"]} + 1 ))

done < "$LOG_FILE"

#Finally, we print our report
echo "--- Log Analysis Report ---"
for type in "${!error_counts[@]}"; do
	echo "$type: ${error_counts[$type]}"
done
	
