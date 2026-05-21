#!/bin/bash

interval=${1:-60}

file="network.csv"

>"$file"

interface="enp0s3"

while true; do
	timestamp=$(date +"%H:%M:%S")

	rx_bytes=$(ip -s link show $interface | awk '/RX:/{getline; print $1}')
	tx_bytes=$(ip -s link show $interface | awk '/TX:/{getline; print $1}')

	rx_kb=$((rx_bytes/1024))
	tx_kb=$((tx_bytes/1024))

	echo "$timestamp; $rx_kb; $tx_kb" >> "$file"

	sleep "$interval"
done
