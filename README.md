# Flask Server - RoboDog Controller

Flask + SocketIO server that runs on the Raspberry Pi, serving a web UI to control the robot's leg servos over I2C. Clients connect to the Pi's Wi-Fi hotspot (RoboDog) and open the web page to send control data.

## Wi-Fi Hotspot Setup with nmcli

The Pi broadcasts its own Wi-Fi network using NetworkManager (`nmcli`). The connection profile is called **Hotspot-1** and uses the `wlan1` interface. The Wifi name is **RoboDog**

Ip range: 10.42.0.1/24
Website: http://10.42.0.1:5050/

```bash
nmcli connection up Hotspot-1
nmcli connection down Hotspot-1
```

You can check its status with:

```bash
nmcli connection show Hotspot-1
```

## Shell Scripts

### `superStart.sh`
The main startup script. Brings up the Hotspot-1 Wi-Fi connection, activates the Python virtual environment, and launches the Flask app in the background using `nohup`. Saves the Flask process PID to `flask.pid` so it can be stopped later. Prints the IP address to connect to.

### `superStop.sh`
The main shutdown script. Reads `flask.pid` to find and kill the running Flask process, then brings down the Hotspot-1 connection.

### `start_hotspot.sh`
Starts only the Wi-Fi hotspot (does not touch the Flask server). Prints the IP address on `wlan1` after starting.

### `stop_hotspot.sh`
Stops only the Wi-Fi hotspot.

## Manually Starting Everything

If the scripts aren't working or you need to do things step by step:

**1. Start the hotspot:**

```bash
sudo nmcli connection up Hotspot-1
```

**2. Check the Pi's IP on wlan1:**

```bash
ip -4 addr show wlan1
```

Look for the `inet` address (usually `10.42.x.1`).

**3. Activate the virtual environment and start Flask:**

```bash
cd ~/Documents/legg
source myenv/bin/activate
python app.py
```

The server runs on port **5050**. From a device connected to RoboDog, open `http://<pi-ip>:5050` in a browser.

**4. To stop:**

Kill the Flask process (`Ctrl+C` if running in the foreground), then:

```bash
sudo nmcli connection down Hotspot-1
```
