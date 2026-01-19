#!/usr/bin/env bash
# $1 is the first argument passed to the script
# $0 is the name of the script


ACTION="$1"
if [[ -z "$ACTION" ]]; then
	echo "Error: No action provided."
	echo "Usage: $0 [start|stop|restart]"
	exit 1
fi

case "$ACTION" in
	start)
		echo "Starting the service.."
		#placing the systemctl start command here
		;;
	stop)
		echo "Stopping the service.."
		#placing the systemctl stop command here
		;;
	*)
		echo "Error: Unknown action $ACTION."
		echo "Usage: $0 [start|stop|restart]"
		exit 1
		;;
esac

