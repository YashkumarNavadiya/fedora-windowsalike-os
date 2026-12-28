# Fedora Windows-Alike OS — Live Workstation Kickstart
lang en_US.UTF-8
keyboard us
timezone America/New_York --utc
selinux --enforcing
firewall --enabled --service=mdns
services --enabled=NetworkManager,ModemManager,bluetooth,cups
network --bootproto=dhcp --device=link --activate
rootpw --lock
user --name=liveuser --groups=wheel --gecos="Live User"
xconfig --startxonboot
bootloader --timeout=5

%packages
@^workstation-product-environment
gnome-tweaks
gnome-extensions-app
gnome-shell-extension-appindicator
gnome-shell-extension-blur-my-shell
gnome-shell-extension-dash-to-dock
jetbrains-mono-fonts
kitty
fastfetch
flatpak
curl
unzip
%end

%post --erroronfail
set -euo pipefail

# 1. Enable unfiltered Flathub remote so GNOME Software has all modern apps
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true
flatpak remote-modify --no-filter flathub || true

# 2. Install system-wide Windows-familiar dconf defaults
mkdir -p /etc/dconf/profile /etc/dconf/db/local.d
cat > /etc/dconf/profile/user << 'EOF'
user-db:user
system-db:local
EOF

cat > /etc/dconf/db/local.d/01-windowsalike << 'EOF'
[org/gnome/desktop/wm/preferences]
button-layout='appmenu:minimize,maximize,close'

[org/gnome/desktop/interface]
color-scheme='prefer-dark'
monospace-font-name='JetBrains Mono 11'
enable-hot-corners=false

[org/gnome/shell]
enabled-extensions=['appindicatorsupport@rgcjonas.gmail.com','blur-my-shell@aunetx','dash-to-dock@micxgx.gmail.com','clipboard-history@alexsaveau.dev']

[org/gnome/shell/extensions/clipboard-history]
toggle-menu=['<Super>v']
history-size=100
enable-typeahead-search=true
EOF

dconf update
%end
