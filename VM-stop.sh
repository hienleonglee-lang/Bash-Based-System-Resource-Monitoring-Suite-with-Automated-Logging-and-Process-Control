#!/bin/bash

#Find the process ID of VM.sh using pgrep
pid=$(pgrep -f "VM.sh")

#Check if the process is running
if [ -z "$pid" ]; then
echo "VM.sh script is currently not running."
else
#Kill all process
kill $pid
echo "VM.sh script has been successfully stopped."
fi

