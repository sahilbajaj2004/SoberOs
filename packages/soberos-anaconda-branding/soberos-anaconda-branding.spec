Name: soberos-anaconda-branding
Version: 1.0
Release: 0.1%{?dist}
Summary: Experimental SoberOS installer branding assets
License: MIT
BuildArch: noarch
Source0: soberos.conf
Requires: soberos-logos

%description
Stages a candidate Anaconda product configuration for live installer testing.
Does not activate the configuration or modify installer storage behavior.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_datadir}/soberos/anaconda/soberos.conf

%files
%{_datadir}/soberos/anaconda/
