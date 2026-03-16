#!/usr/bin/env bash

DEV1="-usb-optical-mouse"
DEV2="elan0788:00-04f3:321a-mouse"
DEV3="elan0788:00-04f3:321a-touchpad"

# Check current state from the touchpad (reliable reference)
STATE=$(hyprctl devices | grep -A 6 "$DEV3" | grep "disabled" | awk '{print $2}')

if [ "$STATE" = "false" ]; then
    # Disable ALL mouse input
    hyprctl keyword device:"$DEV1":enabled false
    hyprctl keyword device:"$DEV2":enabled false
    hyprctl keyword device:"$DEV3":enabled false
else
    # Re-enable ALL mouse input
    hyprctl keyword device:"$DEV1":enabled true
    hyprctl keyword device:"$DEV2":enabled true
    hyprctl keyword device:"$DEV3":enabled true
fi
