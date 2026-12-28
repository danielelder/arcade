#!/usr/bin/env bash
set -e

if [ "$EUID" -ne 0 ]; then
  echo "Please run with sudo: sudo bash $0"
  exit 1
fi

echo "Disabling unneeded services & timers..."

SERVICES=(
  NetworkManager-wait-online.service
  systemd-networkd-wait-online.service
  NetworkManager.service
  wpa_supplicant.service
  dhcpcd.service
  networking.service
  avahi-daemon.service
  avahi-daemon.socket
  systemd-timesyncd.service
  ntp.service
  ModemManager.service
  ssh.service
  ssh.socket
  cups.service
  cups-browsed.service
  udisks2.service
  triggerhappy.service
  apt-daily.service
  apt-daily.timer
  apt-daily-upgrade.service
  apt-daily-upgrade.timer
  man-db.service
  man-db.timer
  dpkg-db-backup.timer
  rpi-eeprom-update.service
  cloud-init-main.service
  cloud-init-local.service
  cloud-init-network.service
  cloud-config.service
  cloud-final.service
  e2scrub_reap.service
)

for unit in "${SERVICES[@]}"; do
  if systemctl list-unit-files "$unit" &>/dev/null; then
    systemctl disable --now "$unit" 2>/dev/null || true
    echo "Disabled: $unit"
  fi
done

echo "Done!"
