# SoberOS RPM repository
Keep Fedora repositories enabled. This supplementary repository is for SoberOS-owned packages only.
Install rpm-build and createrepo_c, build the release RPM with bash scripts/build-release-rpm.sh, then run bash scripts/build-rpm-repo.sh.
Before publishing, generate a dedicated release signing key in a secure environment, sign each RPM using rpmsign, regenerate repository metadata, and create a detached armored signature for repodata/repomd.xml using GPG. Publish the public key and signed repository over HTTPS. Never commit private keys. Verify package and metadata signatures in a disposable VM before enabling the example repository configuration. Hosting and signing are not configured yet.
Phase 9 policy: inherit Fedora Workstation applications without adding optional developer stacks.
