Name: soberos-release
Version: 1.0
Release: 0.1%{?dist}
Summary: SoberOS distribution identity
License: MIT
BuildArch: noarch
Source0: soberos-release
Source1: soberos-info
Requires: bash

%description
Supplemental SoberOS identity for Fedora-based development previews.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_sysconfdir}/soberos/release
install -Dm755 %{SOURCE1} %{buildroot}%{_bindir}/soberos-info

%files
%{_sysconfdir}/soberos/release
%{_bindir}/soberos-info
