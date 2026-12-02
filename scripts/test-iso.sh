#!/usr/bin/env bash
set -euo pipefail
: "${1:?Usage: test-iso.sh path/to/image.iso}"
iso=$(realpath "$1")
[[ -f "$iso" ]] || exit 1
accel=tcg
[[ -r /dev/kvm && -w /dev/kvm ]] && accel=kvm
qemu-system-x86_64 -accel "$accel" -m 4096 -smp 2 -cdrom "$iso" -boot d -nic user,model=virtio -snapshot
