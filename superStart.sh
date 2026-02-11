#!/bin/bash

PROJECT_DIR="$HOME/Documents/legg"
VENV_DIR="$PROJECT_DIR/myenv"
APP_FILE="app.py"
HOTSPOT="Hotspot-1"

echo "Starting hotspot..."
nmcli connection up "$HOTSPOT"

if [ $? -ne 0 ]; then
    echo "Failed to start hotspot."
    exit 1
fi

echo "Hotspot started."

IP=$(ip -4 addr show wlan1 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
echo "Access Flask at: http://$IP:5050"

echo "Activating virtual environment..."
cd "$PROJECT_DIR" || exit
source "$VENV_DIR/bin/activate"

echo "Starting Flask app..."
nohup python "$APP_FILE" > flask.log 2>&1 &

echo $! > flask.pid

echo "Flask started in background (PID $(cat flask.pid))"
