#!/bin/bash

LOG_FILE="/home/kage/SSH_Bruteforce_Detector/logs/network_traffic.log"
THRESHOLD=4

echo "=============================="
echo "===== BRUTEFORCE DETECTOR ===="
echo "=============================="

echo "		--THE NETWORK LOG IS--		"
cat $LOG_FILE


## 1. Extracting and data counting
FAILED_ATTEMPTS=$(grep "FAILED" "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -nr)

## 2. Attempts and alert checking
echo "$FAILED_ATTEMPTS" | while read -r COUNT IP; do
    # Let's check if COUNT is not void
    if [ -n "$COUNT" ]; then
        if [ "$COUNT" -gt "$THRESHOLD" ]; then
            	echo " "
		echo "CHEKING ATTEMPTS"
		echo "----------------"
		echo "🚨 [ALERT] Possibile Brute Force from IP: $IP ($COUNT attempts failed)"
		echo " " 
        fi
    fi
done
