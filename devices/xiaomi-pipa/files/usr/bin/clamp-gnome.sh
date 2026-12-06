#!/bin/bash

sleep 5

SHELL_PID=$(pgrep -x gnome-shell)

if [ ! -z "$SHELL_PID" ]; then
    /usr/bin/uclampset -m 512 -M 1024 -p $SHELL_PID
fi
