# Preflight Checklist

Use this before sending commands through NetBird/MAVLink.

## Bench Test

- Props removed.
- Flight controller powered safely.
- QGroundControl receives heartbeat.
- Attitude updates when the vehicle is moved.
- Battery, GPS, mode, and arming state appear correctly.
- `mavlink-router` logs show no repeated serial errors.
- NetBird peer status is connected.

## Command Test

- Change flight mode while disarmed.
- Upload and download a small test mission.
- Verify command acknowledgment in QGroundControl.
- Confirm the local pilot can take over.

## Failsafe Test

- RTL configured and tested.
- Geofence configured if required by the team.
- Battery failsafe configured.
- Telemetry-loss failsafe behavior understood.
- RC/controller failsafe behavior understood.

## Range/Field Test

- Start with short-distance ground tests.
- Confirm link quality before takeoff.
- Keep the aircraft within legal and team-approved operating limits.
- Keep a local observer/pilot ready during early tests.
