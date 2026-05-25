# QGroundControl Setup

QGroundControl receives MAVLink from the Pi/server over UDP port `14550`.

## UDP Link

In QGroundControl:

1. Open Application Settings.
2. Open Comm Links.
3. Add a new link.
4. Type: `UDP`.
5. Listening port: `14550`.
6. Save and connect.

QGroundControl may also auto-detect MAVLink on UDP `14550`, but an explicit link makes testing easier.

## Windows Firewall

If QGroundControl does not receive telemetry on Windows, run this from an elevated PowerShell window:

```powershell
.\windows\open-qgc-udp-14550.ps1
```

## Connection Test

With props removed:

1. Power the flight controller.
2. Confirm the Pi/server is online in NetBird.
3. Start QGroundControl.
4. Check for vehicle heartbeat, attitude, GPS, and battery.
5. Move the vehicle by hand and confirm the attitude indicator updates.

If there is no vehicle:

- Check the UART device, such as `/dev/ttyS0` or `/dev/ttyUSB0`.
- Check baud rate. Start with `57600`.
- Check ArduPilot `SERIALx_PROTOCOL` and `SERIALx_BAUD`.
- Check `sudo journalctl -u mavlink-router -f` on the Pi.
