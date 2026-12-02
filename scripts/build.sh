#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"
: "${FEDORA_KS:?Set FEDORA_KS to the matching Fedora 45 Workstation live Kickstart}"
FEDORA_KS=$(realpath "$FEDORA_KS")
[[ -f "$FEDORA_KS" ]] || { echo 'Kickstart not found' >&2; exit 1; }
for cmd in ksflatten ksvalidator; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
mkdir -p output
flat=$(mktemp --suffix=.ks)
trap 'rm -f "$flat"' EXIT
(cd "$(dirname "$FEDORA_KS")" && ksflatten -c "$(basename "$FEDORA_KS")" -o "$flat")
printf '\n' >> "$flat"
cat kickstarts/soberos-extra.ks >> "$flat"
ksvalidator -v F45 "$flat"
if [[ ${1:-} == --validate-only ]]; then echo 'Kickstart validation passed'; exit 0; fi
command -v livemedia-creator >/dev/null
result="$root/output/build-$(date +%Y%m%d-%H%M%S)"
sudo livemedia-creator --make-iso --no-virt --ks "$flat" --project SoberOS --releasever 45 --volid SoberOS-1-0 --iso-only --iso-name SoberOS-1.0-x86_64.iso --resultdir "$result"
iso=$(find "$result" -type f -name 'SoberOS-1.0-x86_64.iso' -print -quit)
[[ -n "$iso" ]] || { echo 'ISO not found' >&2; exit 1; }
(cd "$(dirname "$iso")" && sha256sum "$(basename "$iso")" > SHA256SUMS)
printf 'ISO: %s\n' "$iso"
