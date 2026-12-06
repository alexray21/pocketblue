#!/bin/bash

gdbus monitor --system --dest org.freedesktop.login1 --object-path /org/freedesktop/login1 |
while read -r line; do
  if [[ "$line" == *"PrepareForSleep (true,)"* ]]; then
    # gsettings set org.gnome.settings-daemon.peripherals.touchscreen orientation-lock true
    gsettings set org.gnome.settings-daemon.plugins.power ambient-enabled false
  elif [[ "$line" == *"PrepareForSleep (false,)"* ]]; then
    sleep 4
    # gsettings set org.gnome.settings-daemon.peripherals.touchscreen orientation-lock false
    gsettings set org.gnome.settings-daemon.plugins.power ambient-enabled true
  fi
done
