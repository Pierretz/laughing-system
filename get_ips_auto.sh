#!/bin/bash

# Ethernet interface name
INTERFACE="eth0"

# Find next available numbered output file
i=1
while [[ -e "ip_list_$i.txt" ]]; do
  ((i++))
done

echo "🔎 Starting Bettercap scan on $INTERFACE..."
# Run Bettercap in background and save PID
sudo bettercap -iface $INTERFACE -eval "net.probe on; net.show" > result_temp.txt &
BPID=$!

# Wait for fixed time
WAIT=15
echo "⏳ Scanning for $WAIT seconds..."
sleep $WAIT

# Stop Bettercap process after 15 seconds
echo "🛑 Stopping Bettercap..."
sudo kill $BPID 2>/dev/null

# Extract only IPs
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' result_temp.txt | sort -u > "ip_list_$i.txt"

# Cleanup temp file
rm result_temp.txt

# Done
echo "✅ Saved IPs to ip_list_$i.txt"
