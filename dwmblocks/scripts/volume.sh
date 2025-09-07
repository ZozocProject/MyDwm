#!/bin/bash

DEVICE="alsa_output.pci-0000_04_00.6.analog-stereo"

VOL=$(pamixer --get-volume)
MUTE=$(pamixer --get-mute)

if [ "$MUTE" = "true" ]; then
    echo " Muted"
else
    if [ "$VOL" -lt 30 ]; then
        echo " $VOL%"
    else
        echo " $VOL%"
    fi
fi


