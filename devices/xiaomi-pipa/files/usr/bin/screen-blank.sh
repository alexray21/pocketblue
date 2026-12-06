#!/bin/bash

DISPLAY_STATUS=$(< /sys/class/drm/card0/card0-DSI-1/dpms)
SESSION_ID=$(loginctl show-user "$USER" --property=Display --value 2>/dev/null)
LOCK_STATUS=$(loginctl show-session "$SESSION_ID" -p LockedHint --value 2>/dev/null)
if [ $LOCK_STATUS == "no" ]; then
	loginctl lock-session
else
	if [ $DISPLAY_STATUS = "On" ]; then
		busctl --user set-property org.gnome.Mutter.DisplayConfig /org/gnome/Mutter/DisplayConfig org.gnome.Mutter.DisplayConfig PowerSaveMode i 1
	else
		busctl --user set-property org.gnome.Mutter.DisplayConfig /org/gnome/Mutter/DisplayConfig org.gnome.Mutter.DisplayConfig PowerSaveMode i 0
	fi
fi
