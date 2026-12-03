Name: soberos-repos
Version: 1.0
Release: 0.1%{?dist}
Summary: Disabled SoberOS repository configuration preview
License: MIT
BuildArch: noarch
Source0: soberos.repo.example

%description
Stages an example repository configuration. No network repository is enabled.

%install
install -Dm644 %{SOURCE0} %{buildroot}%{_datadir}/soberos/repository/soberos.repo.example

%files
%{_datadir}/soberos/repository/soberos.repo.example
