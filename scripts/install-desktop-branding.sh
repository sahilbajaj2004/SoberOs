#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
[[ $EUID -eq 0 ]] || { echo "Run as root in a test VM" >&2; exit 1; }
install -Dm644 "$root/branding/desktop/95-soberos" /etc/dconf/db/local.d/95-soberos
mkdir -p /etc/dconf/profile
profile=/etc/dconf/profile/user
if [[ ! -e "$profile" ]]; then
  printf 'user-db:user\nsystem-db:local\n' > "$profile"
elif ! grep -qx 'system-db:local' "$profile"; then
  printf '\nsystem-db:local\n' >> "$profile"
fi
if [[ -f "$root/branding/wallpaper/default.jpg" ]]; then
  install -Dm644 "$root/branding/wallpaper/default.jpg" /usr/share/backgrounds/soberos/default.jpg
  sed -i 's@/soberos/default.svg@/soberos/default.jpg@g' /etc/dconf/db/local.d/95-soberos
fi
dconf update
echo "Desktop defaults installed. Existing user overrides are preserved."
