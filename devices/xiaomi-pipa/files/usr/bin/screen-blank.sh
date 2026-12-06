#!/bin/bash

DISPLAY_STATUS=$(< /sys/class/drm/card0/card0-DSI-1/dpms)
LOCK_STATUS=$(loginctl show-session $(loginctl | grep seat0  | awk '{print $1}') -p LockedHint)
if [ $LOCK_STATUS == "LockedHint=no" ]; then
	loginctl lock-session
else
	if [ $DISPLAY_STATUS = "On" ]; then
		busctl --user set-property org.gnome.Mutter.DisplayConfig /org/gnome/Mutter/DisplayConfig org.gnome.Mutter.DisplayConfig PowerSaveMode i 1
	else
		busctl --user set-property org.gnome.Mutter.DisplayConfig /org/gnome/Mutter/DisplayConfig org.gnome.Mutter.DisplayConfig PowerSaveMode i 0
	fi
fi
