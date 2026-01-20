#!/usr/bin/env bash
# -A means associatve array, and we need to declare it.
declare -A servers_with_ips

# Then, we add the elements of the array
servers_with_ips[web-01]="192.168.1.10"
servers_with_ips[web-02]="192.168.1.11"
servers_with_ips[db-01]="192.168.1.20"

# Alternatively,  we can declare and add items in the same line

declare -A users=( [admin]="ahmed" [guest]="user1" [test]="user2" )

echo "Web-01 ip is: ${servers_with_ips[web-01]}"
echo "Web-02 ip is: ${servers_with_ips[web-02]}"
echo "Admin user is: ${users[admin]}"
echo "Guest user is: ${users[guest]}"
