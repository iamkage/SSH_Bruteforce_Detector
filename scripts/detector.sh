#!/bin/bash

# 1. RELATIVE PATH GITHUB REPOSITORY
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$SCRIPT_DIR/../logs/network_traffic.log"

# 2. PERSONALIZING THRESHOLD
THRESHOLD="${1:-4}"
if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]]; then
       echo "❌ ERROR: Threshold must be a number" >&2
       exit 1
   fi

echo "=============================="
echo "===== BRUTEFORCE DETECTOR ===="
echo "=============================="

# 3. CHECKING LOG EXISTENCE
if [[ ! -f "$LOG_FILE" ]]; then
    echo "❌ ERROR: Log file not found at: $LOG_FILE"
    echo "Please ensure the sample log exists in the 'logs/' directory."
    exit 1
fi

echo "                -- THE NETWORK LOG IS --"
echo ""
cat "$LOG_FILE"
echo ""
echo "CHECKING ATTEMPTS (Threshold: > $THRESHOLD)"
echo "-----------------------------------------"

# 4. CONTROL CICLING
FAILED_ATTEMPTS=$(grep "FAILED" "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -nr)

echo "$FAILED_ATTEMPTS" | while read -r COUNT IP; do
    if [[ -n "$COUNT" ]] && [[ "$COUNT" =~ ^[0-9]+$ ]]; then
        if [[ "$COUNT" -gt "$THRESHOLD" ]]; then
            echo "🚨 [ALERT] Possible Brute Force from IP: $IP ($COUNT attempts failed)"
        fi
    fi
done
