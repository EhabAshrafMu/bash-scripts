#!/usr/bin/env bash
#This is the list of servers
servers=("web-01" "web-02" "db-01" "monitoring")
echo "This first server is: ${servers}"
echo "The database server is: ${servers[1]}"
echo "Total servers: ${#servers[@]}"
servers+=("new-server")
echo "Total servers: ${#servers[@]}"
