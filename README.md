# laughing-system
README
About

rooted_cheker_net.sh is a Bash script that scans a list of Android devices over the network using ADB (Android Debug Bridge) and checks whether each device is rooted.

The script:

Reads IP addresses from a text file.

Connects to each device on a chosen ADB port (default: 5555).

Runs root checks in parallel for faster scanning.

Saves results into log files for easy review.

This tool is useful for administrators, security testers (in authorized environments), and developers managing multiple Android devices.

⚠️ Disclaimer:
Use this script only on devices you own or have explicit permission to test. Unauthorized use may be illegal.

Requirements

Linux/Unix environment with Bash

adb installed and accessible in your system’s PATH

Network access to the target devices (port 5555 or custom port must be open)

A text file containing device IPs (e.g., iplist.txt)
