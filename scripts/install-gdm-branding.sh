#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
[[ $EUID -eq 0 ]] || { echo "Run as root in a test VM" >&2; exit 1; }
command -v dconf >/dev/null
gsettings list-keys org.gnome.login-screen | grep -qx logo || { echo "GDM logo setting unavailable" >&2; exit 1; }
install -Dm644 "$root/branding/soberos-logo-dark.svg" /usr/share/soberos/branding/soberos-logo-dark.svg
install -Dm644 "$root/branding/gdm/90-soberos" /etc/dconf/db/gdm.d/90-soberos
mkdir -p /etc/dconf/profile
profile=/etc/dconf/profile/gdm
if [[ ! -e "$profile" ]]; then
  printf 'user-db:user\nsystem-db:gdm\n' > "$profile"
elif ! grep -qx 'system-db:gdm' "$profile"; then
  printf '\nsystem-db:gdm\n' >> "$profile"
fi
dconf update
echo "GDM branding installed. Reboot the test VM to verify."
