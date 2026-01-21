#!/usr/bin/env bash
# 1. Get today's date 
# we use +%Y-%m-%d to format it

today=$(date +"%Y-%m-%d")

# 2. create a dynamic directory name

backup_dir="backup-$today"
source_file="/var/log/syslog"

echo "Checking for the existence of directory: $backup_dir"
if [[ -d "$backup_dir" ]]; then
	echo "Directory already exits"
else
	echo "Directory doesn't exist. Creating backup directory: $backup_dir"
	mkdir "$backup_dir"
	echo "Backup directory created successfully"
fi

# 3. Checking if the source file exists AND readable
if [[ ! -f "$source_file" || ! -r "$source_file" ]]; then
	echo "Error: Source file $source_file doesn't exist or isn't readable. Exiting..."
	exit 1
fi

# 4. Chick if the source file is empty
if [[ ! -s "$source_file" ]]; then
	echo "Warning: source file $source_file is empty. Backing up anyway."
fi

cp "$source_file" "$backup_dir/syslog.bak"
echo "Backup of $source_file completed successfully to $backup_dir"

