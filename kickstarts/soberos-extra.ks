%post --erroronfail
mkdir -p /etc/soberos /usr/share/backgrounds/soberos /etc/dconf/profile /etc/dconf/db/local.d
printf 'SoberOS 1.0 development preview\n' > /etc/soberos/release
cat > /usr/share/backgrounds/soberos/default.svg <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1200" viewBox="0 0 1920 1200"><defs><linearGradient id="g" x2="1" y2="1"><stop stop-color="#101018"/><stop offset="1" stop-color="#34205a"/></linearGradient></defs><rect width="1920" height="1200" fill="url(#g)"/><path d="M1100 1200L1920 300V1200Z" fill="#8b5cf6" opacity=".12"/></svg>
SVG
if [ ! -e /etc/dconf/profile/user ]; then
printf 'user-db:user\nsystem-db:local\n' > /etc/dconf/profile/user
fi
cat > /etc/dconf/db/local.d/90-soberos <<'DCONF'
[org/gnome/desktop/background]
picture-uri='file:///usr/share/backgrounds/soberos/default.svg'
picture-uri-dark='file:///usr/share/backgrounds/soberos/default.svg'
[org/gnome/desktop/interface]
color-scheme='prefer-dark'
DCONF
dconf update
%end
