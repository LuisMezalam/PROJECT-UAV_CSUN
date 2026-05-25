# UAV MAVLink NetBird Relay

This repository contains setup notes and scripts for routing MAVLink telemetry from an ArduPilot/PX4 flight controller to QGroundControl over a private NetBird network.

## What This Does

Recommended onboard layout:

```text
Flight controller TELEM/UART
  -> Raspberry Pi companion computer
  -> mavlink-router via MAVLink Anywhere
  -> NetBird private VPN
  -> QGroundControl laptop UDP 14550
```

Ground-relay layout:

```text
Drone telemetry radio
  -> ground telemetry radio
  -> ground Pi/server
  -> mavlink-router via MAVLink Anywhere
  -> NetBird private VPN
  -> teammate QGroundControl laptop UDP 14550
```

The onboard layout can work beyond local radio range if the Pi has internet access through LTE, Wi-Fi, or another backhaul. The ground-relay layout only shares telemetry after the ground station has received it.

## Important GitHub Hosting Note

GitHub is great for hosting this repository, setup scripts, documentation, and a static project page. It is not the right place to host the live MAVLink/NetBird server:

- GitHub Pages hosts static HTML/CSS/JS only.
- GitHub Actions runners are temporary jobs, not persistent UDP relay servers.
- MAVLink telemetry needs an always-on machine with network access: Raspberry Pi, campus server, VPS, or NetBird-managed peers.

Use GitHub for version control. Use NetBird plus your Pi/server for the actual network.

## Quick Start

1. Create or join a NetBird account at <https://netbird.io/>.
2. Add the QGroundControl laptop as a NetBird peer.
3. Create a NetBird setup key for the Raspberry Pi or ground relay.
4. On the Pi, run:

```bash
git clone https://github.com/YOUR_USERNAME/uav-mavlink-netbird-relay.git
cd uav-mavlink-netbird-relay
sudo NETBIRD_SETUP_KEY="paste-key-here" \
  QGC_NETBIRD_IP="100.x.y.z" \
  UART_DEVICE="/dev/ttyS0" \
  BAUD_RATE="57600" \
  ./pi/setup-pi.sh
```

5. In QGroundControl, create or use a UDP link listening on port `14550`.
6. Test with props removed before sending any command.

## Common Values

| Setting | Typical value |
| --- | --- |
| QGC UDP port | `14550` |
| SiK radio baud | `57600` |
| Pi UART | `/dev/ttyS0` |
| USB telemetry adapter | `/dev/ttyUSB0` |
| ArduPilot TELEM2 protocol | `SERIAL2_PROTOCOL = 2` |
| ArduPilot TELEM2 baud | `SERIAL2_BAUD = 57` |

## Repository Layout

```text
pi/setup-pi.sh                  Raspberry Pi setup script
windows/open-qgc-udp-14550.ps1  Windows firewall helper
docs/netbird-setup.md           NetBird setup checklist
docs/qgroundcontrol.md          QGroundControl link setup
docs/preflight-checklist.md     Ground and flight test checklist
docs/github-hosting.md          Why GitHub should not host the live relay
```

## Safety Notes

- Keep a local pilot and RC/telemetry backup available during early tests.
- Do not expose MAVLink UDP ports directly to the public internet.
- Use NetBird access policies so only teammates can reach the Pi/server.
- Validate RTL, geofence, battery failsafe, and telemetry-loss behavior before flight.
- Avoid joystick/manual flying over internet VPN links unless latency and failover behavior are well understood.
