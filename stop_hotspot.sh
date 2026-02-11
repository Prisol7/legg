#!/bin/bash

echo "Stopping Hotspot-1..."

nmcli connection down Hotspot-1

if [ $? -eq 0 ]; then
    echo "Hotspot stopped."
else
    echo "Failed to stop hotspot."
fi
