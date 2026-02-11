#!/bin/bash

echo "Starting Hotspot-1..."

nmcli connection up Hotspot-1

if [ $? -eq 0 ]; then
    IP=$(ip -4 addr show wlan1 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
    echo "Hotspot started successfully!"
    echo "Access Flask at: http://$IP:5000"
else
    echo "Failed to start hotspot."
fi
