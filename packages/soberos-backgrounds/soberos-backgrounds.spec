Name: soberos-backgrounds
Version: 1.0
Release: 0.1%{?dist}
Summary: SoberOS desktop wallpapers
License: MIT
BuildArch: noarch
Source0: default.svg
Source1: soberos.xml
Conflicts: soberos-gnome-defaults < 1.0-0.2

%description
SoberOS placeholder wallpaper and GNOME wallpaper catalog.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_datadir}/backgrounds/soberos/default.svg
install -Dm644 %{SOURCE1} %{buildroot}%{_datadir}/gnome-background-properties/soberos.xml

%files
%{_datadir}/backgrounds/soberos/
%{_datadir}/gnome-background-properties/soberos.xml
