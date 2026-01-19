#!/usr/bin/env bash
#defining the function 
get_formated_date() {
	local name="$1"
	local date
	date=$(date +"%Y-%m-%d")
	echo "$name (Date: $date)"
}

#calling the funtion
user_string=$(get_formated_date "Ehab")
report_string=$(get_formated_date "Monthly Report")

echo "Result 1: $user_string"
echo "Resutl 2: $report_string"
