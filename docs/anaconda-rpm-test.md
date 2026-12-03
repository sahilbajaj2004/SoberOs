# Anaconda branding RPM test

This optional RPM stages a candidate product overlay at /usr/share/soberos/anaconda/soberos.conf and depends on soberos-logos. It does not activate any configuration or replace web UI assets.

Use a disposable live Fedora 45 VM with an empty virtual disk. Record rpm -qa 'anaconda*' and inspect installed Anaconda configuration and product definitions (rpm -ql anaconda-core where installed). Verify supported Product keys and configuration precedence against the installed version before activating the candidate. Do not assume product_name or product_version are supported by the web UI.

If verified, stage the overlay under the supported configuration directory before starting the installer; keep the original files and remove only the SoberOS overlay on rollback. Check installer logs for configuration errors. Verify welcome screen, product name, language, storage selection, encryption, installation completion and first boot. Test only the disposable virtual disk. Do not alter storage defaults or bypass confirmation screens.

The logo assets are available but no web UI patch is included. Keep this package out of the mandatory desktop meta-package and production ISO until validated. The live installer package should not be required on the installed desktop.
