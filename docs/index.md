# UAV MAVLink NetBird Relay

This project helps a senior design UAV team route MAVLink telemetry to QGroundControl over NetBird.

## Start Here

- [NetBird setup](netbird-setup.md)
- [QGroundControl setup](qgroundcontrol.md)
- [Preflight checklist](preflight-checklist.md)
- [GitHub hosting limits](github-hosting.md)

## Live System

The live relay runs on a Raspberry Pi, laptop, campus server, or VPS. GitHub hosts this documentation and the setup scripts.

```text
Flight controller
  -> Raspberry Pi / relay server
  -> NetBird
  -> QGroundControl UDP 14550
```
