#!/usr/bin/env bash
set -euo pipefail

readonly MAVLINK_ANYWHERE_DIR="${MAVLINK_ANYWHERE_DIR:-/opt/mavlink-anywhere}"
readonly MAVLINK_ANYWHERE_REPO="${MAVLINK_ANYWHERE_REPO:-https://github.com/alireza787b/mavlink-anywhere.git}"
readonly UART_DEVICE="${UART_DEVICE:-/dev/ttyS0}"
readonly BAUD_RATE="${BAUD_RATE:-57600}"
readonly QGC_UDP_PORT="${QGC_UDP_PORT:-14550}"
readonly EXTRA_ENDPOINTS="${EXTRA_ENDPOINTS:-}"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo so it can install packages and create services." >&2
  exit 1
fi

if [[ -z "${QGC_NETBIRD_IP:-}" ]]; then
  cat >&2 <<'MSG'
Missing QGC_NETBIRD_IP.

Example:
  sudo NETBIRD_SETUP_KEY="nb-setup-key" QGC_NETBIRD_IP="100.x.y.z" ./pi/setup-pi.sh
MSG
  exit 1
fi

endpoints="${QGC_NETBIRD_IP}:${QGC_UDP_PORT}"
if [[ -n "${EXTRA_ENDPOINTS}" ]]; then
  endpoints="${endpoints},${EXTRA_ENDPOINTS}"
fi

echo "Installing base packages..."
apt-get update
apt-get install -y ca-certificates curl git

if ! command -v netbird >/dev/null 2>&1; then
  echo "Installing NetBird..."
  curl -fsSL https://pkgs.netbird.io/install.sh | sh
else
  echo "NetBird is already installed."
fi

if [[ -n "${NETBIRD_SETUP_KEY:-}" ]]; then
  echo "Bringing NetBird up with setup key..."
  netbird up --setup-key "${NETBIRD_SETUP_KEY}" || true
else
  cat <<'MSG'
NETBIRD_SETUP_KEY was not provided.
If this Pi is not already joined to your NetBird network, run:
  sudo netbird up
or:
  sudo netbird up --setup-key <SETUP_KEY>
MSG
fi

echo "Preparing MAVLink Anywhere in ${MAVLINK_ANYWHERE_DIR}..."
if [[ -d "${MAVLINK_ANYWHERE_DIR}/.git" ]]; then
  git -C "${MAVLINK_ANYWHERE_DIR}" pull --ff-only
else
  mkdir -p "$(dirname "${MAVLINK_ANYWHERE_DIR}")"
  git clone "${MAVLINK_ANYWHERE_REPO}" "${MAVLINK_ANYWHERE_DIR}"
fi

chmod +x "${MAVLINK_ANYWHERE_DIR}/install_mavlink_router.sh"
chmod +x "${MAVLINK_ANYWHERE_DIR}/configure_mavlink_router.sh"

echo "Installing mavlink-router through MAVLink Anywhere..."
"${MAVLINK_ANYWHERE_DIR}/install_mavlink_router.sh"

echo "Configuring MAVLink router..."
"${MAVLINK_ANYWHERE_DIR}/configure_mavlink_router.sh" \
  --headless \
  --uart "${UART_DEVICE}" \
  --baud "${BAUD_RATE}" \
  --endpoints "${endpoints}"

echo "Restarting services..."
systemctl restart netbird || true
systemctl restart mavlink-router

cat <<MSG

Setup complete.

Router input:
  UART device: ${UART_DEVICE}
  Baud rate:   ${BAUD_RATE}

MAVLink output endpoint(s):
  ${endpoints}

Check services:
  sudo systemctl status netbird
  sudo systemctl status mavlink-router
  sudo journalctl -u mavlink-router -f

NetBird status:
  netbird status

MSG
