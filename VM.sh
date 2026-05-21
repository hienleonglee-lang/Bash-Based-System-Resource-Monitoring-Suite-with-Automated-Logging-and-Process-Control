#!/bin/bash
echo "VM.sh shell script for Virtual Memory Resource Monitoring Program."

#(a)Clear contents of existing VM.csv file
truncate -s 0 VM.csv

#(g)Set the default period to 60 seconds if no period is provided
period=60

#(g)Check if a period parameter is provided by the user
if [ -n "$1" ]; then
period="$1"
fi

#(f)Loop continuously to monitor the task with the highest VSZ
while true; do

#(b)Get the current time in hh:mm:ss format
time=$(date +"%T")

#(c)Get the task with the highest VSZ
highest_VSZ=$(ps -eo vsz,comm --sort=-vsz | head -n 2 | tail -n 1)

#(d)Extract the VSZ and task name
VSZ=$(echo $highest_VSZ | awk '{print $1}')
process_name=$(echo $highest_VSZ | awk '{print $2}')

#(e)Store the values into VM.csv with proper formatting
echo "$time;$process_name;$VSZ">> VM.csv

#(g)Wait for the specified period before the next reading
sleep $period

done 

