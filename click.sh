#!/usr/bin/env bash

#get input from user 
echo "Please type a number: 100 -> google 200 ->Facebook"

read -p "Please enter the number: " NUMBER

case "$NUMBER" in 
	100)
		curl https://www.google.com
		;;
	200)
		curl https://www.facebook.com
		;;
	*)
		echo "Error: No number was specified. Exiting..."
		exit 1
		;;
esac
