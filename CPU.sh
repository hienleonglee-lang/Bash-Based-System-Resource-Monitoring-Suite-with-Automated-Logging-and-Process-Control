#!/bin/bash

#(a) Clear Previous Content in CPU.csv file
> CPU.csv

#(g) Determine the period by argument (default=60s)
interval=${1:-60}

#(f) Run an infinite loop
while true
do

	#(b) Get the current time (hr:min:sec)
	# +%T to get in corrent format
	current_time=$(date +%T)
	
	#(c) Get the name of highest CPU utilization - Before last coloumn field
	highestName=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR==2 {
	for (i=1; i<NF; i++) { 
		printf "%s",$i} print ""}')

	#(d) Get the percentage of highest CPU utilization - Last column field
	highestPercent=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR==2 {print $(NF)}')

	#(e) Store value into CPU.csv
	echo "$current_time ; $highestName; $highestPercent" >> CPU.csv
	
	#(g) Wait to specified interval
	sleep $interval

done

