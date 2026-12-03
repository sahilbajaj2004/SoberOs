# GRUB theme test
Use an installed disposable Fedora 45 VM and take a snapshot. Install the soberos-grub-theme RPM. It only stages artwork in /usr/share/soberos/grub.
Inspect findmnt /boot and /boot/efi, /etc/default/grub and /boot/grub2/grub.cfg. The theme must be readable by GRUB; on encrypted root or separate /boot, stage a copy under /boot/grub2/themes/soberos. Do not overwrite EFI stub configuration or reinstall GRUB.
Back up /etc/default/grub and /boot/grub2/grub.cfg before changing anything. Set GRUB_THEME to the staged theme path, GRUB_TERMINAL_OUTPUT to gfxterm, and ensure the menu is visible for testing. Check available GRUB fonts; theme font rendering is unverified.
On Fedora 45 regenerate /boot/grub2/grub.cfg with grub2-mkconfig -o /boot/grub2/grub.cfg and validate with grub2-script-check before rebooting. If errors occur restore backups before reboot. Verify normal and recovery entries, UEFI and Secure Boot where supported. Roll back using the backups and remove the staged theme only after reverting configuration.
No automatic activation, boot entry renaming, or ISO integration yet.
