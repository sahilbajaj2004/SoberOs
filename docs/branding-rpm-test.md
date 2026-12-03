# Branding RPM preview

Use an installed Fedora 45 GNOME Boxes guest, not the host. Snapshot first.
Run bash scripts/build-branding-rpms.sh as a normal user.
Install the three generated local RPMs together with sudo dnf install ./output/rpms/*.rpm (use a clean output directory).
Check /etc/dconf/profile/user contains system-db:local. If absent, add it while preserving existing entries; if no profile exists, create one with user-db:user followed by system-db:local. Run sudo dconf update and log out. Test a fresh user because existing user settings override defaults.
Verify wallpaper, accent, dark preference and soberos-info. Remove the preview packages and test rollback in the guest.
This iteration retains Fedora os-release, Plymouth, GDM and installer branding. The wallpaper is a placeholder pending redistribution rights. RPMs are unsigned development builds; no public release or KIWI integration yet.
