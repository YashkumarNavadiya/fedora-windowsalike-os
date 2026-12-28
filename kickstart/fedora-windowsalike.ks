# Fedora Windows-Alike OS — Live Workstation Kickstart
lang en_US.UTF-8
keyboard us
timezone America/New_York --utc
selinux --enforcing
firewall --enabled --service=mdns --service=kdeconnect
services --enabled=NetworkManager,ModemManager,bluetooth,cups
network --bootproto=dhcp --device=link --activate
rootpw --lock
user --name=liveuser --groups=wheel --gecos="Live User"
xconfig --startxonboot
bootloader --timeout=5
zerombr
clearpart --all --initlabel
part / --size=12288

repo --name="fedora" --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=fedora-$releasever&arch=$basearch
repo --name="updates" --mirrorlist=https://mirrors.fedoraproject.org/mirrorlist?repo=updates-released-f$releasever&arch=$basearch

%packages
@^workstation-product-environment
gnome-tweaks
gnome-extensions-app
gnome-system-monitor
gnome-shell-extension-appindicator
gnome-shell-extension-blur-my-shell
gnome-shell-extension-dash-to-dock
gnome-shell-extension-gsconnect
jetbrains-mono-fonts
kitty
fastfetch
flatpak
curl
unzip
git
%end

%post --erroronfail
set -euo pipefail

# 1. Enable unfiltered Flathub remote so GNOME Software has all modern apps
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true
flatpak remote-modify --no-filter flathub || true

# 2. Pre-configure modern Kitty terminal defaults (Windows Terminal feel)
mkdir -p /etc/xdg/kitty
cat > /etc/xdg/kitty/kitty.conf << 'EOF'
font_family      JetBrains Mono
font_size        11.0
background_opacity 0.92
background_blur  1
window_padding_width 8
tab_bar_style    powerline
confirm_os_window_close 0
EOF

# 3. Install system-wide Windows-familiar dconf defaults & shortcuts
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
clock-show-weekday=true

[org/gnome/shell]
enabled-extensions=['appindicatorsupport@rgcjonas.gmail.com','blur-my-shell@aunetx','dash-to-dock@micxgx.gmail.com','clipboard-history@alexsaveau.dev','gsconnect@andyholmes.github.io']

[org/gnome/shell/extensions/clipboard-history]
toggle-menu=['<Super>v']
history-size=100
enable-typeahead-search=true

[org/gnome/settings-daemon/plugins/media-keys]
custom-keybindings=['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/','/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/']

[org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0]
name='File Explorer (Win+E)'
command='nautilus'
binding='<Super>e'

[org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1]
name='Task Manager (Ctrl+Shift+Esc)'
command='gnome-system-monitor'
binding='<Control><Shift>Escape'
EOF

dconf update
%end
