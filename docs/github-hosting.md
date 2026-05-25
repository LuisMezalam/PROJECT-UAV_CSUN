# GitHub Hosting Limits

GitHub should host this repository, not the live MAVLink relay.

## GitHub Pages

GitHub Pages is useful for a static documentation site. It can host files such as:

- HTML
- CSS
- JavaScript
- Markdown-generated documentation

It cannot run NetBird, mavlink-router, a UDP server, or a persistent flight telemetry service.

## GitHub Actions

GitHub Actions is useful for automation such as:

- Linting scripts
- Building docs
- Packaging releases

It is not designed to be an always-on network server. Hosted runners are temporary jobs and should not be used as a persistent drone relay.

## Use These Instead

For the live system, use one of:

- Raspberry Pi companion computer on the drone
- Raspberry Pi or laptop as a ground relay
- Campus Linux server
- VPS with a public IP if self-hosting NetBird management
- NetBird managed cloud plus your own Pi peers

For this project, NetBird managed cloud plus a Pi peer is the simplest path.
