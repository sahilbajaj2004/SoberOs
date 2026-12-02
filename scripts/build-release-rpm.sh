#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
src="$root/packages/soberos-release"
top="$root/output/rpmbuild"
mkdir -p "$top"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS}
cp "$src/soberos-release" "$src/soberos-info" "$top/SOURCES/"
rpmbuild -bb --define "_topdir $top" "$src/soberos-release.spec"
