Name: soberos-gdm-branding
Version: 1.0
Release: 0.1%{?dist}
Summary: SoberOS GNOME login screen defaults
License: MIT
BuildArch: noarch
Source0: 90-soberos
Requires: soberos-logos
Requires: gdm
Requires: dconf

%description
Sets the SoberOS logo in the GDM dconf database. Requires the GDM profile to reference that database.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_sysconfdir}/dconf/db/gdm.d/90-soberos

%post
dconf update

%postun
dconf update

%files
%config(noreplace) %{_sysconfdir}/dconf/db/gdm.d/90-soberos
