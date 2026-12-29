#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="${1:-mame-arcade.service}"

if [ "$EUID" -ne 0 ]; then
  echo "Please run with sudo: sudo bash $0"
  exit 1
fi

echo "Installing build dependencies..."
apt-get update
apt-get install -y gcc libsdl2-dev

echo "Creating SDL2 nocursor preload source..."
mkdir -p /usr/local/src /usr/local/lib "/etc/systemd/system/${SERVICE_NAME}.d"

cat << 'EOF' > /usr/local/src/nocursor.c
#include <SDL2/SDL.h>

int SDL_ShowCursor(int toggle) {
    (void)toggle;
    return SDL_DISABLE;
}

void SDL_SetCursor(SDL_Cursor *cursor) {
    (void)cursor;
}
EOF

echo "Compiling /usr/local/lib/libnocursor.so..."
gcc -shared -fPIC /usr/local/src/nocursor.c -o /usr/local/lib/libnocursor.so

echo "Configuring systemd drop-in override for ${SERVICE_NAME}..."
cat << 'EOF' > "/etc/systemd/system/${SERVICE_NAME}.d/nocursor.conf"
[Service]
Environment=LD_PRELOAD=/usr/local/lib/libnocursor.so
EOF

echo "Done!"
