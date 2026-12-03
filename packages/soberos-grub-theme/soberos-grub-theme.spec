Name: soberos-grub-theme
Version: 1.0
Release: 0.1%{?dist}
Summary: Optional SoberOS GRUB menu theme
License: MIT
BuildArch: noarch
Source0: theme.txt
Source1: logo.png
Source2: selected.png
Requires: grub2-common

%description
SoberOS GRUB artwork. Does not modify boot configuration or signed binaries.

%install
mkdir -p %{buildroot}%{_datadir}/soberos/grub
install -m644 %{SOURCE0} %{SOURCE1} %{buildroot}%{_datadir}/soberos/grub/
for part in nw n ne w c e sw s se; do
  install -m644 %{SOURCE2} %{buildroot}%{_datadir}/soberos/grub/selected_${part}.png
done

%files
%{_datadir}/soberos/grub/
