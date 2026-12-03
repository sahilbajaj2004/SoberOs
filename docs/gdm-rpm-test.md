# GDM branding test
Snapshot the installed Fedora guest. Build the RPMs using scripts/build-branding-rpms.sh (requires rpm-build and librsvg2-tools).
Install the soberos-logos and soberos-gdm-branding RPMs together using DNF.
Check that the org.gnome.login-screen schema has a logo key using gsettings list-keys org.gnome.login-screen.
Inspect /etc/dconf/profile/gdm. If missing, create it with user-db:user, system-db:gdm and file-db:/usr/share/gdm/greeter-dconf-defaults (the last entry only if that file exists). If present, preserve existing entries and ensure system-db:gdm is included before any fallback file-db. Back up the profile before editing.
Run sudo dconf update and reboot the guest. Do not restart GDM from an active desktop session.
Verify the logo is legible and login works. Remove the GDM branding package and restore the profile backup to roll back. Reboot.
This does not replace Fedora logos in Settings, GRUB, installer or Plymouth. GDM support and rendering must be tested on Fedora 45. Packages remain optional until verified.
