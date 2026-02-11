from flask import Flask, render_template
from flask_socketio import SocketIO
import time

app = Flask(__name__)
socketio = SocketIO(app, cors_allowed_origins="*")

# I2C setup
try:
    import smbus
    bus = smbus.SMBus(1)
    time.sleep(2)
    I2C_ADDRESS = 0x08
    i2c_available = True
    print("I2C bus initialized at address 0x08")
except Exception as e:
    bus = None
    i2c_available = False
    print(f"I2C not available ({e}), running in debug mode")

last_send_time = 0
SEND_INTERVAL = 0.1


@app.route("/")
def index():
    return render_template("index.html")


@socketio.on("control_data")
def handle_control_data(data):
    global last_send_time

    current_time = time.time()
    if current_time - last_send_time < SEND_INTERVAL:
        return

    last_send_time = current_time

    left_leg = str(int(data["left_leg"]))
    left_joint = str(int(data["left_joint"]))
    right_leg = str(int(data["right_leg"]))
    right_joint = str(int(data["right_joint"]))

    send_value = f"{left_leg:>3}/{left_joint:>3}/{right_leg:>3}/{right_joint:>3}"
    print(send_value)

    if i2c_available:
        try:
            byte_data = send_value.encode("utf-8")
            bus.write_i2c_block_data(I2C_ADDRESS, 0, list(byte_data))
        except Exception as e:
            print(f"I2C send error: {e}")


if __name__ == "__main__":
    socketio.run(app, host="0.0.0.0", port=5050, debug=True)
