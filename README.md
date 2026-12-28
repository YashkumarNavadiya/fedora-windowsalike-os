# Fedora Windows-Alike OS (`fedora-windowsalike-os`)

[![CI](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/ci.yml/badge.svg)](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/ci.yml)
[![Build & Release Live ISO](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/release-iso.yml/badge.svg)](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/release-iso.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A **beginner-friendly, Windows-familiar Fedora Workstation Live ISO** built for users switching from Windows 10/11 to Linux — with a dock/taskbar, Minimize/Maximize/Close buttons, `Win+V` (`Super+V`) clipboard history, `Win+E` File Explorer, `Ctrl+Shift+Esc` Task Manager, unfiltered Flathub app store, and a modern GPU-accelerated terminal **pre-configured out of the box**.

> **Why this project exists:** Standard GNOME/Fedora ships without minimize/maximize buttons, without clipboard history, with a filtered software store, and with a bare terminal — forcing Windows switchers to hunt down tweaks on day one. **`fedora-windowsalike-os`** bakes every essential desktop quality-of-life feature directly into the ISO.

---

## What Ships Out of the Box (Zero Manual Setup)

| Windows Feature | Included in `fedora-windowsalike-os` |
| :--- | :--- |
| **Dock / Taskbar & System Tray** | Pre-configured `dash-to-dock` + `appindicator` tray icons |
| **Minimize / Maximize / Close** | `button-layout='appmenu:minimize,maximize,close'` enabled by default |
| **`Win+V` Clipboard History** | Searchable clipboard history with pinned items bound to `Super+V` |
| **`Win+E` File Explorer** | Opens Files (`nautilus`) via `Super+E` |
| **`Ctrl+Shift+Esc` Task Manager** | Opens `gnome-system-monitor` via `Ctrl+Shift+Esc` |
| **Modern App Store** | **Unfiltered Flathub** enabled out of the box in GNOME Software |
| **Modern Terminal** | **Kitty & Ptyxis** with `JetBrains Mono`, 92% opacity + blur, and `fastfetch` |
| **Visual Polish** | `blur-my-shell` panel/overview blur + dark mode |
| **Phone Sync (Android & iPhone)** | **GSConnect (KDE Connect)** pre-installed + firewall ports `1714-1764` open out of the box |
| **Media & Drivers** | Full Fedora Workstation hardware support + live USB Anaconda GUI installer |

---

## Windows → Linux Quick Cheat Sheet

| Action | Shortcut / App |
| :--- | :--- |
| Clipboard History | `Super + V` (`Win + V`) |
| File Explorer | `Super + E` (`Win + E`) |
| Task Manager | `Ctrl + Shift + Esc` |
| Lock Screen | `Super + L` |
| App Switcher | `Alt + Tab` |
| Install Apps (Chrome, Discord, Steam, Bottles for `.exe`) | Open **Software** (powered by unfiltered Flathub) |

---

## System Requirements
- **CPU:** 64-bit (`x86_64`) dual-core or better
- **RAM:** 4 GB minimum (8 GB+ recommended)
- **Storage:** 25 GB+ free disk space
- **USB Drive:** 8 GB+ for Live/Installer USB

---

## Download & Install (For End Users)

1. Download the latest `.iso` (or `.iso.part00`, `.iso.part01` parts if >2 GB) and `.sha256` from **[GitHub Releases](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/releases)**.
   - If split into `.part*` files, reassemble before flashing:
     - **Linux / macOS:** `cat Fedora-WindowsAlike-OS-41-x86_64.iso.part* > Fedora-WindowsAlike-OS-41-x86_64.iso`
     - **Windows (PowerShell):** `cmd /c copy /b Fedora-WindowsAlike-OS-41-x86_64.iso.part* Fedora-WindowsAlike-OS-41-x86_64.iso`
2. Verify the checksum, then flash to an 8 GB+ USB drive using **Rufus** (Windows), **balenaEtcher**, or **Ventoy**.
3. Boot from USB to try the full **Live Desktop**, or click **Install to Hard Drive** to install permanently.

---

## Build the ISO Yourself (For Developers)

```bash
git clone https://github.com/YashkumarNavadiya/fedora-windowsalike-os.git
cd fedora-windowsalike-os
sudo ./scripts/build_iso.sh
```

Output `.iso` and `.sha256` files are written to `./out/`.

---

## FAQ (Switching from Windows to Linux)
- **Is this affiliated with Microsoft or Red Hat/Fedora?** No — this is an independent open-source Fedora-based Kickstart/ISO spin; it uses no proprietary Windows assets or trademarks.
- **Can I run Windows `.exe` apps?** Yes — install **Bottles** or **Wine** directly from the built-in Software store (Flathub).
- **Can I update it like regular Fedora?** Yes. Once installed, it uses standard Fedora `dnf` and Flatpak/Flathub updates.

## License
MIT — see [LICENSE](LICENSE).
