# SoberOS 1.0 — Phase 2 development preview
Fedora 45 Workstation derivative. Source only; no ISO has been built or boot-tested.

## Build
Use a disposable Fedora 45 VM with 60 GB free disk, preferably 8 GB RAM. The no-virt image builder runs privileged operations; do not run it on your daily-use host. Obtain the official matching Fedora Workstation live Kickstart and all its includes from Fedora's kickstarts repository (https://pagure.io/fedora-kickstarts). Verify the release branch and file names against upstream.

```bash
bash scripts/setup.sh
export FEDORA_KS=/absolute/path/to/fedora-live-workstation.ks
bash scripts/build.sh --validate-only
bash scripts/build.sh
```
The output directory contains the ISO and SHA256SUMS if successful. Copy the ISO to your host and install QEMU there for testing.

```bash
bash scripts/test-iso.sh /path/to/SoberOS-1.0-x86_64.iso
```
The smoke-test VM has no writable physical disk attached. For installation testing create a separate VM with a blank virtual disk using virt-manager. Check live boot, GNOME, network, installer, reboot, updates and wallpaper. Do not install on physical hardware until these pass.

## Branding and limitations
The Kickstart adds a release marker, a purple wallpaper and dark GNOME defaults. Existing upstream dconf profiles may override these defaults. Fedora os-release, boot and installer branding remain unchanged for private development; review trademark and license requirements before redistribution. Fedora package names, Kickstart compatibility, ISO generation and GNOME behavior require verification on Fedora 45. No SELinux disabling is performed by these scripts. If Lorax reports an environment restriction, consult its documentation rather than disabling host security.
