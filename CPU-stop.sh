#!/bin/bash

# Find the PID of running CPU.sh script
# Avoid matching grep itself
pid=$(ps -ef | grep '[C]PU.sh' | awk '{print $2}')

# Check CPU.sh running or not
if [ -z "$pid" ]; then # if no running
	echo "CPU.sh is not running now!"
else # if running
	echo "Stopping CPU.sh (PID: $pid)..."
	kill $pid
	echo "CPU.sh Stop Successffully!" 
fi
