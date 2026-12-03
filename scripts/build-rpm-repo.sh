#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
src="${1:-$root/output/rpmbuild/RPMS}"
dest="$root/output/repository/45/x86_64"
command -v createrepo_c >/dev/null
mkdir -p "$dest"
mapfile -d '' rpms < <(find "$src" -type f \( -name '*.noarch.rpm' -o -name '*.x86_64.rpm' \) -print0)
(("${#rpms[@]}" > 0)) || { echo "No RPMs found" >&2; exit 1; }
for rpm in "${rpms[@]}"; do
  cp -- "$rpm" "$dest/"
done
createrepo_c --update "$dest"
echo "Local repository: $dest"
