# NetBird Setup

NetBird is the private VPN layer. It lets the Raspberry Pi/server and QGroundControl laptop reach each other even when they are on different Wi-Fi networks.

## Devices

Add these as NetBird peers:

- QGroundControl laptop
- Raspberry Pi companion computer or ground relay server
- Optional teammate laptops

## QGroundControl Laptop

1. Install NetBird from <https://netbird.io/>.
2. Sign in with the team account or invited user account.
3. Confirm the laptop appears in the NetBird dashboard.
4. Write down the laptop's NetBird IP. It usually looks like `100.x.y.z`.

That laptop IP becomes `QGC_NETBIRD_IP` for the Pi setup script.

## Raspberry Pi

For a headless Pi, create a setup key in the NetBird dashboard, then run:

```bash
sudo NETBIRD_SETUP_KEY="paste-key-here" \
  QGC_NETBIRD_IP="100.x.y.z" \
  ./pi/setup-pi.sh
```

After setup:

```bash
netbird status
ip addr show wt0
```

## Access Policy

Keep the policy small:

- Allow teammates to reach the Pi/server.
- Allow UDP `14550` from the Pi/server to QGroundControl peers.
- Allow SSH only for teammates who need maintenance access.

Do not expose MAVLink ports directly to the public internet.
