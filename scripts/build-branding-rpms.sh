#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
top=$(mktemp -d)
trap 'rm -rf "$top"' EXIT
mkdir -p "$top"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS} "$root/output/rpms"
cp "$root/branding/desktop/95-soberos" "$top/SOURCES/"
cp "$root/branding/wallpaper/"{default.svg,soberos.xml} "$top/SOURCES/"
cp "$root/packages/soberos-release/soberos-release" "$root/packages/soberos-release/soberos-info" "$top/SOURCES/"
bash "$root/scripts/render-branding.sh" "$top/SOURCES"
cp "$root/branding/plymouth/"{soberos.plymouth,soberos.script} "$top/SOURCES/"
cp "$root/branding/"{soberos-logo.svg,soberos-logo-dark.svg,soberos-logo-light.svg} "$top/SOURCES/"
cp "$root/branding/gdm/90-soberos" "$top/SOURCES/"
cp "$root/branding/grub/theme.txt" "$top/SOURCES/"
rsvg-convert "$root/branding/grub/selected.svg" -o "$top/SOURCES/selected.png"
cp "$root/branding/anaconda/soberos.conf" "$top/SOURCES/"
cp "$root/repository/soberos.repo.example" "$top/SOURCES/"
for pkg in soberos-repos soberos-anaconda-branding soberos-grub-theme soberos-backgrounds soberos-release soberos-gnome-defaults soberos-desktop soberos-plymouth soberos-logos soberos-gdm-branding; do
  rpmbuild --define "_topdir $top" -bb "$root/packages/$pkg/$pkg.spec"
done
find "$top/RPMS" -type f -name '*.rpm' -exec cp -t "$root/output/rpms" {} +
