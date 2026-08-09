#!/bin/bash

# 1. Determinazione dinamica della cartella dello script (Path Relativo)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$SCRIPT_DIR/../logs/network_traffic.log"

# 2. Soglia configurabile (usa il primo argomento $1 se presente, altrimenti default = 4)
THRESHOLD="${1:-4}"

echo "=============================="
echo "===== BRUTEFORCE DETECTOR ===="
echo "=============================="

# 3. Error Handling: Verifichiamo se il file di log esiste davvero
if [ ! -f "$LOG_FILE" ]; then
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

# 4. Pipeline e ciclo di controllo
FAILED_ATTEMPTS=$(grep "FAILED" "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -nr)

echo "$FAILED_ATTEMPTS" | while read -r COUNT IP; do
    if [ -n "$COUNT" ]; then
        if [ "$COUNT" -gt "$THRESHOLD" ]; then
            echo "🚨 [ALERT] Possible Brute Force from IP: $IP ($COUNT attempts failed)"
        fi
    fi
done
