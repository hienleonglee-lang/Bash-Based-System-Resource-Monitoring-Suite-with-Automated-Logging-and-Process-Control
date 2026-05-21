#!/bin/bash
# (a)  clear the previous data
> RAM.csv

#(g) set a default interval 60s 
interval=${1:-60}
#(f)
#handle the ctrl c to stop
trap "echo 'Monitoring stopped by user'; exit" SIGINT
echo "RAM  monitoring started (Interval: $interval sec). Press Ctrl+C to stop."

#monitoring
# (f) loop
while true;do 
#(b) Get the current time 
time=$(date +"%T")

# (c) (d)
# -ps command sorts by %MEM in descending order
# awk filters out system processes and extracts process name and %MEM
#get the data
process_data=$(ps -eo %mem,comm --sort=-%mem --no-headers | head -5 |
 awk '{
if ($2 ~ /[Ii]solated/ || $2 ~ /^\[|kthreadd|systemd|COMMAND/) next;
printf "%s;%.1f",$2,$1;
exit;
}')


# fallback if no valid process found
if [ -z "$process_data" ];then
process_data="NoValidProcess;0"
fi

#(e)- store in csv
echo "$time;$process_data" >> RAM.csv

#wait for next interval
sleep "$interval"
done
