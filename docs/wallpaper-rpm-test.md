# Wallpaper RPM test
Use a disposable installed Fedora guest. Move old output/rpms aside before rebuilding, so old GNOME defaults RPMs are not installed alongside new ones. Build using bash scripts/build-branding-rpms.sh.
Install the new soberos-backgrounds and soberos-gnome-defaults RPMs in the same DNF transaction. The old GNOME defaults package owned the wallpaper; the new release transfers ownership to soberos-backgrounds.
Verify rpm -qf /usr/share/backgrounds/soberos/default.svg reports soberos-backgrounds. Open GNOME Settings > Appearance and select SoberOS Default. Test both color schemes and a fresh user. Existing user preferences are not reset.
The final cityscape is not included; original artwork and redistribution permission remain outstanding. No ISO rebuild is required for this test.
