#!/bin/bash

# kill all process of RAM.sh and their children
pkill -f "RAM.sh"
pkill -f "sleep.*RAM.sh"

# verify that nothing remains
if pgrep -f "RAM.sh" >/dev/null; then
#force kill if they are still running
pkill -9 -f "RAM.sh"
pkill -9 -f "sleep.*RAM.sh"

if pgrep -f "RAM.sh"; then
echo "Failed to kill"
ps -fp $(pgrep -f "RAM.sh")
exit 1
fi
fi

echo "RAM mononitoring stopped successfully"
echo "Last 3 entries:"
tail -n 3 RAM.csv 2>/dev/null || echo "no log file found"
exit 0
