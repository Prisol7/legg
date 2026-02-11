#!/bin/bash

PROJECT_DIR="$HOME/Documents/legg"
VENV_DIR="$PROJECT_DIR/myenv"
HOTSPOT="Hotspot-1"

cd "$PROJECT_DIR" || exit

if [ -f flask.pid ]; then
    PID=$(cat flask.pid)
    echo "Stopping Flask (PID $PID)..."
    kill $PID
    rm flask.pid
else
    echo "No Flask PID file found."
fi

echo "Stopping hotspot..."
nmcli connection down "$HOTSPOT"

echo "Done."
