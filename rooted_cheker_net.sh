#!/bin/bash

# Prompt for the IP list file
read -p "Enter the name of the IP list file (e.g., iplist.txt): " IP_FILE

# Check if the file exists
if [[ ! -f "$IP_FILE" ]]; then
    echo "[!] File '$IP_FILE' does not exist. Exiting."
    exit 1
fi

# Ask for ADB port (default 5555)
read -p "Enter ADB port [default: 5555]: " PORT
PORT=${PORT:-5555}

# Max parallel connections (adjust based on system/network)
MAX_PARALLEL=10

# Logs
SUCCESS_LOG="adb_rooted.txt"
FAIL_LOG="adb_failed.txt"
NOT_ROOTED_LOG="adb_not_rooted.txt"
OUTPUT_LOG="adb_output.log"

# Create/clear log files
> "$SUCCESS_LOG"
> "$FAIL_LOG"
> "$NOT_ROOTED_LOG"
> "$OUTPUT_LOG"

echo "[*] Starting scan at $(date)"
echo "[*] Using ADB port: $PORT"
echo "[*] Logs will be saved to:"
echo "    - Rooted devices: $SUCCESS_LOG"
echo "    - Not rooted: $NOT_ROOTED_LOG"
echo "    - Failed: $FAIL_LOG"
echo "    - Detailed output: $OUTPUT_LOG"
echo

# Function to test one IP
check_ip() {
    IP="$1"
    echo "[-] Testing $IP..." | tee -a "$OUTPUT_LOG"

    # Ping check
    if ! ping -c 1 -W 1 "$IP" &> /dev/null; then
        echo "[!] Host unreachable: $IP" | tee -a "$FAIL_LOG" "$OUTPUT_LOG"
        return
    fi

    # Try to connect
    adb connect "$IP:$PORT" &> /dev/null
    sleep 1

    # Check if connected
    if adb devices | grep -q "$IP:$PORT"; then
        echo "[+] Connected to $IP" | tee -a "$OUTPUT_LOG"

        # Try to get root status
        ROOT_CHECK=$(adb -s "$IP:$PORT" shell su -c "id" 2>&1)

        echo "[*] su -c 'id' output from $IP: $ROOT_CHECK" >> "$OUTPUT_LOG"

        if echo "$ROOT_CHECK" | grep -q "uid=0"; then
            echo "[✓] Root access confirmed: $IP" | tee -a "$SUCCESS_LOG"
        elif echo "$ROOT_CHECK" | grep -iq "not found\|permission denied"; then
            echo "[✗] Not rooted: $IP" | tee -a "$NOT_ROOTED_LOG"
        else
            echo "[?] Unknown response, assuming not rooted: $IP" | tee -a "$NOT_ROOTED_LOG"
        fi

        adb disconnect "$IP:$PORT" &> /dev/null
    else
        if adb devices | grep -q "$IP.*unauthorized"; then
            echo "[!] Unauthorized device: $IP — please accept USB debugging prompt." | tee -a "$FAIL_LOG" "$OUTPUT_LOG"
        else
            echo "[!] Failed to connect to $IP" | tee -a "$FAIL_LOG" "$OUTPUT_LOG"
        fi
    fi
}

# Export function and vars for parallel execution
export -f check_ip
export PORT SUCCESS_LOG FAIL_LOG NOT_ROOTED_LOG OUTPUT_LOG

# Run all checks in parallel (10 at a time)
cat "$IP_FILE" | xargs -P $MAX_PARALLEL -I {} bash -c 'check_ip "$@"' _ {}

echo
echo "[✓] Scan complete at $(date)"
