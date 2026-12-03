Name: soberos-logos
Version: 1.0
Release: 0.1%{?dist}
Summary: SoberOS visual identity assets
License: MIT
BuildArch: noarch
Source0: soberos-logo-dark.svg
Source1: soberos-logo-light.svg
Source2: soberos-logo.svg

%description
SoberOS logos for dark and light backgrounds. Does not replace Fedora-owned assets.

%install
mkdir -p %{buildroot}%{_datadir}/soberos/branding
install -m644 %{SOURCE0} %{SOURCE1} %{SOURCE2} %{buildroot}%{_datadir}/soberos/branding/

%files
%{_datadir}/soberos/branding/
