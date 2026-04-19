# laughing-system
README
About
firstly please execute the get_auto script so as you can get the ip this just checks if the android is rooted this might be your one step towards achiveing a goal
atleast maybe

rooted_cheker_net.sh is a Bash script that scans a list of Android devices over the network using ADB (Android Debug Bridge) and checks whether each device is rooted.

The script:

Reads IP addresses from a text file.

Connects to each device on a chosen ADB port (default: 5555).

Runs root checks in parallel for faster scanning.

Saves results into log files for easy review.

This tool is useful for administrators, security testers (in authorized environments), and developers managing multiple Android devices.

</br> Disadvantages: </br>
--  Slow --</br>
-- Might not be realtime if it's a large network and dhcp serve has a lease time of 30min or Less 😂 --</br>
--Complicated to use if you wont understand --
 </br>⚠️ Disclaimer:
 Use this script only on devices you own or have explicit permission to test. Unauthorized use may be illegal.

Requirements

Linux/Unix environment with Bash

bettercap intalled

adb installed and accessible in your system’s PATH

Network access to the target devices (port 5555 or custom port must be open)

A text file containing device IPs (e.g., iplist.txt)
