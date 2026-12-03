#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
top=$(mktemp -d)
trap 'rm -rf "$top"' EXIT
mkdir -p "$top"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS} "$root/output/rpms"
cp "$root/branding/desktop/95-soberos" "$top/SOURCES/"
cat > "$top/SOURCES/default.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1200" viewBox="0 0 1920 1200"><defs><linearGradient id="g" x2="1" y2="1"><stop stop-color="#101018"/><stop offset="1" stop-color="#34205a"/></linearGradient></defs><rect width="1920" height="1200" fill="url(#g)"/><path d="M1100 1200L1920 300V1200Z" fill="#8b5cf6" opacity=".12"/></svg>
SVG
cp "$root/packages/soberos-release/soberos-release" "$root/packages/soberos-release/soberos-info" "$top/SOURCES/"
bash "$root/scripts/render-branding.sh" "$top/SOURCES"
cp "$root/branding/plymouth/"{soberos.plymouth,soberos.script} "$top/SOURCES/"
cp "$root/branding/"{soberos-logo.svg,soberos-logo-dark.svg,soberos-logo-light.svg} "$top/SOURCES/"
cp "$root/branding/gdm/90-soberos" "$top/SOURCES/"
for pkg in soberos-release soberos-gnome-defaults soberos-desktop soberos-plymouth soberos-logos soberos-gdm-branding; do
  rpmbuild --define "_topdir $top" -bb "$root/packages/$pkg/$pkg.spec"
done
find "$top/RPMS" -type f -name '*.rpm' -exec cp -t "$root/output/rpms" {} +
