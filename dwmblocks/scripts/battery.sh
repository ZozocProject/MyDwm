#!/bin/bash

for BAT in BAT0 BAT1; do
    if [ -d /sys/class/power_supply/$BAT ]; then
        STATUS=$(cat /sys/class/power_supply/$BAT/status)
        if [ "$STATUS" = "Discharging" ] || [ "$STATUS" = "Charging" ]; then
            CAPACITY=$(cat /sys/class/power_supply/$BAT/capacity)
            ICON=""

            if [ "$STATUS" = "Charging" ]; then
                ICON=""
            elif [ "$CAPACITY" -ge 80 ]; then
                ICON=""
            elif [ "$CAPACITY" -ge 60 ]; then
                ICON=""
            elif [ "$CAPACITY" -ge 40 ]; then
                ICON=""
            elif [ "$CAPACITY" -ge 20 ]; then
                ICON=""
            else
                ICON=""
            fi

            echo "$ICON $CAPACITY%"
            exit 0
        fi
    fi
done

echo " No battery"

