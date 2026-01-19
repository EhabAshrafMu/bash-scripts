#!/usr/bin/env bash

#Outer Loop
for i in 1 2 3; do
	echo "--- Outer Loop (i=$i) ---"

	#Inner Loop
	for j in 'a' 'b' 'c'; do
		echo "Inner loop (j=$j)"
		if [[ "$j" == "b" ]]; then
			echo "Found 'b', exiting all loops (break 2)"
			break 2
		fi
	done
	echo "End of OUter loop (i=$i)"
done

