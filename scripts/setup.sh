#!/usr/bin/env bash
set -euo pipefail
source /etc/os-release
[[ $ID == fedora && $VERSION_ID == 45 ]] || { echo 'Use a disposable Fedora 45 build VM.' >&2; exit 1; }
sudo dnf install -y lorax pykickstart git qemu-system-x86-core
