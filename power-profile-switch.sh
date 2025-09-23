#!/bin/bash

current_profile=$(powerprofilesctl get)

read -p "Choose power mode: 
    1) Power Saver
    2) Balanced
    3) Performance

Your choice (number)? : " choice

case "$choice" in
	1)
		echo "Switching to Power Saver  mode."
		sudo powerprofilesctl set power-saver
		current_profile="power-saver";;
	2)
		echo "Switching to Balanced mode."
		sudo powerprofilesctl set balanced
		current_profile="balanced";;
	3)
		echo "Switching to Performance mode."
		sudo powerprofilesctl set performance
		current_profile="performance";;
	*)
    	echo "Switching to Balanced mode."
		sudo powerprofilesctl set balanced
		current_profile="balanced";;
esac

echo "
"

if [ "$current_profile" = $(powerprofilesctl get) ]; then
	echo "Successfully switched to $current_profile!"
else
	echo "Failed to switch to $current_profile!"
fi

read -n 1 -s -r -p "

Press any key to continue..."
