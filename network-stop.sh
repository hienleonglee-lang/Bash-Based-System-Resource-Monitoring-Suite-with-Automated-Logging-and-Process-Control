#!/bin/bash

pids=$(pgrep -f "./network.sh")

if [ -n "$pids" ]; then
	for pid in $pids; do
		kill "$pid" && echo "Killed process ID: $pid" || echo "Failed to kill process ID: $pid"
	done
else
	echo "No running network.sh process found."
fi
