# Fedora Windows-Alike OS (`fedora-windowsalike-os`)

[![CI](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/ci.yml/badge.svg)](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A **beginner-friendly, Windows-familiar Fedora Workstation Live ISO** built for users switching from Windows 10/11 to Linux — with a bottom taskbar, Start-style app menu, Minimize/Maximize/Close buttons, `Win+V` (`Super+V`) clipboard history, unfiltered Flathub app store, and a modern GPU-accelerated terminal **pre-configured out of the box**.

> **Why this project exists:** Standard GNOME/Fedora ships without minimize/maximize buttons, without clipboard history, with a filtered software store, and with a bare terminal — forcing Windows switchers to hunt down tweaks on day one. **`fedora-windowsalike-os`** bakes every essential desktop quality-of-life feature directly into the ISO.

---

## What Ships Out of the Box (Zero Manual Setup)

| Windows Feature | Included in `fedora-windowsalike-os` |
| :--- | :--- |
| **Bottom Taskbar & Start Menu** | Pre-configured `dash-to-panel` + `arcmenu` + system tray (`appindicator`) |
| **Minimize / Maximize / Close** | `button-layout='appmenu:minimize,maximize,close'` enabled by default |
| **`Win+V` Clipboard History** | Searchable clipboard history with pinned items bound to `Super+V` |
| **Modern App Store** | **Unfiltered Flathub** enabled out of the box in GNOME Software |
| **Modern Terminal** | **Ptyxis & Kitty** with `JetBrains Mono` fonts and clean dark theme |
| **Visual Polish** | `blur-my-shell` panel/overview blur + desktop icons |
| **Windows `.exe` Compatibility** | **Bottles** (Wine prefix manager) ready from Flathub |
| **Media & Drivers** | Full multimedia codecs + live USB Anaconda GUI installer |

---

## Download & Install (For End Users)

1. Download the latest `.iso` and `.sha256` from **[GitHub Releases](https://github.com/YashkumarNavadiya/fedora-windowsalike-os/releases)**.
2. Verify the checksum, then flash to a USB drive (8 GB+) using **Rufus** (Windows), **balenaEtcher**, or **Ventoy**.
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
- **Can I update it like regular Fedora?** Yes. Once installed, it uses standard Fedora `dnf` and Flatpak/Flathub updates.

## License
MIT — see [LICENSE](LICENSE).
