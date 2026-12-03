# Plymouth RPM test
Use an installed disposable Fedora 45 VM with a snapshot. Install rpm-build and librsvg2-tools, then run bash scripts/build-branding-rpms.sh as a normal user.
Install output/rpms/soberos-plymouth-*.rpm with DNF. Record the current theme using plymouth-set-default-theme and confirm soberos appears in plymouth-set-default-theme -l.
Activate using sudo plymouth-set-default-theme -R soberos. If that command fails, do not reboot until the previous theme is restored and initramfs regeneration succeeds.
Reboot and test startup, shutdown, and encrypted-disk password prompts in a separate encrypted VM. Test text fallback and Escape.
Rollback: sudo plymouth-set-default-theme -R PREVIOUS_THEME (replace with recorded name), then remove soberos-plymouth using DNF.
The theme is experimental and deliberately not a dependency of soberos-desktop until boot tests pass. No host changes or ISO integration are performed by package installation.
