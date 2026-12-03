Name: soberos-gnome-defaults
Version: 1.0
Release: 0.1%{?dist}
Summary: SoberOS GNOME appearance defaults
License: MIT
BuildArch: noarch
Source0: 95-soberos
Source1: default.svg
Requires: dconf
Requires: gsettings-desktop-schemas

%description
Default GNOME appearance for SoberOS. Existing user preferences are preserved.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_sysconfdir}/dconf/db/local.d/95-soberos
install -Dm644 %{SOURCE1} %{buildroot}%{_datadir}/backgrounds/soberos/default.svg

%post
dconf update

%postun
dconf update

%files
%config(noreplace) %{_sysconfdir}/dconf/db/local.d/95-soberos
%{_datadir}/backgrounds/soberos/default.svg
