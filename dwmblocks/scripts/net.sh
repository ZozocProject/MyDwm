#!/bin/bash

IF="wlan0"

SSID=$(iwctl station "$IF" show | awk -F 'Connected network' '/Connected network/ {gsub(/^[ \t]+|[ \t]+$/, "", $2); print $2}')

if [ -n "$SSID" ]; then
    echo " $SSID"
else
    echo " No Wi-Fi"
fi



