#!/bin/bash

# Get the current power profile
current_profile=$(powerprofilesctl get)

read -p "Choose power mode: 
    1) Power Saver
    2) Balanced
    3) Performance

Your choice (number)? : " choice

case "$choice" in
	1)
		echo "Switching to Power Saver  mode."
		sudo powerprofilesctl set power-saver;;
	2)
		echo "Switching to Balanced mode."
		sudo powerprofilesctl set balanced;;
	3)
		echo "Switching to Performance mode."
		sudo powerprofilesctl set performance;;
	*)
    		echo "Switching to Balanced mode."
		sudo powerprofilesctl set balanced;;
esac

read -n 1 -s -r -p "
Press any key to continue..."
