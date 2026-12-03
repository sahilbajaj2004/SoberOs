Name: soberos-plymouth
Version: 1.0
Release: 0.1%{?dist}
Summary: Experimental SoberOS boot splash
License: MIT
BuildArch: noarch
Source0: soberos.plymouth
Source1: soberos.script
Source2: logo.png
Source3: dot.png
Requires: plymouth
Requires: plymouth-plugin-script
Requires: plymouth-scripts

%description
Optional SoberOS Plymouth theme. Installation does not activate the theme.

%install
mkdir -p %{buildroot}%{_datadir}/plymouth/themes/soberos
install -m644 %{SOURCE0} %{SOURCE1} %{SOURCE2} %{SOURCE3} %{buildroot}%{_datadir}/plymouth/themes/soberos/

%files
%{_datadir}/plymouth/themes/soberos/
