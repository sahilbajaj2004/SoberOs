#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
: "${SOBEROS_SIGNING_FPR:?Set full GPG signing key fingerprint}"
[[ "$SOBEROS_SIGNING_FPR" =~ ^[[:xdigit:]]{40}$ ]] || { echo "Expected full 40-digit fingerprint" >&2; exit 1; }
src=$(realpath "${1:-$root/output/rpms}")
dest="$root/output/signed-repository"
[[ ! -e "$dest" ]] || { echo "Move existing signed-repository aside first" >&2; exit 1; }
for cmd in gpg rpmsign rpmkeys createrepo_c; do command -v "$cmd" >/dev/null; done
gpg --list-secret-keys "$SOBEROS_SIGNING_FPR" >/dev/null
mkdir -p "$root/output"
stage=$(mktemp -d "$root/output/.signed-repo.XXXXXX")
trap 'rm -rf "$stage"' EXIT
mkdir -p "$stage/45/x86_64" "$stage/keys" "$stage/rpmdb"
gpg --armor --export "$SOBEROS_SIGNING_FPR" > "$stage/keys/RPM-GPG-KEY-soberos"
test -s "$stage/keys/RPM-GPG-KEY-soberos"
rpmkeys --dbpath "$stage/rpmdb" --import "$stage/keys/RPM-GPG-KEY-soberos"
shopt -s nullglob
rpms=("$src"/soberos-*.noarch.rpm "$src"/soberos-*.x86_64.rpm)
(( ${#rpms[@]} > 0 )) || { echo "No SoberOS RPMs" >&2; exit 1; }
for pkg in "${rpms[@]}"; do
  target="$stage/45/x86_64/$(basename "$pkg")"
  cp -- "$pkg" "$target"
  rpmsign --define "_gpg_name $SOBEROS_SIGNING_FPR" --addsign "$target"
  rpmkeys --dbpath "$stage/rpmdb" --checksig "$target"
done
createrepo_c "$stage/45/x86_64"
meta="$stage/45/x86_64/repodata/repomd.xml"
gpg --local-user "$SOBEROS_SIGNING_FPR" --armor --detach-sign "$meta"
gpg --verify "$meta.asc" "$meta"
rm -rf "$stage/rpmdb"
mv -- "$stage" "$dest"
echo "Signed repository staged at $dest; not published."
