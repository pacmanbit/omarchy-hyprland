# Omarchy + Hyprland Portable Setup

[![Omarchy](https://img.shields.io/badge/Omarchy-4.6%2B-blue?style=flat-square)](https://omarchy.org/)
[![Hyprland](https://img.shields.io/badge/Hyprland-0.54%2B%20Lua-00d4aa?style=flat-square)](https://hypr.land/)
[![Shell](https://img.shields.io/badge/Bar-Quickshell-89b4fa?style=flat-square)](https://quickshell.outfoxxed.me/)
[![OS](https://img.shields.io/badge/Linux-Arch%20%7C%20Fedora%20%7C%20Debian%20%7C%20Void-1793d1?style=flat-square)](#other-linux-distributions-fedora-debianubuntu-void-opensuse-nix)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](LICENSE)

A clean, portable **Omarchy 4.6+ & Hyprland (Lua)** dotfiles and desktop setup with an automated installer for **native Omarchy**, **standard Arch Linux**, and **other Linux distributions** — supporting both fresh installs and existing Hyprland setups with automatic backups.

## Highlights

- **Native Omarchy 4.6+ & Portable Support**: Automatically detects `/usr/share/omarchy` on native Omarchy installs (never shadowing system updates) and falls back to the bundled user-space runtime (`~/.local/share/omarchy`) on standard Arch or other Linux distros.
- **Hyprland Lua Configuration**: Modular `~/.config/hypr/*.lua` setup (`hyprland.lua`, `bindings.lua`, `monitors.lua`, `input.lua`, `looknfeel.lua`, `autostart.lua`) for Hyprland `>= 0.54` (tested on `0.57+`).
- **Omarchy 4.6 Quickshell Bar Layout**:
  - Centered `centerBegin` / `center` / `centerEnd` bar layout with dock disabled by default (`dock.visibility: "off"`).
  - **System Stats widget** (`CPU %` & `RAM %`).
  - **Optional Add-on**: [Islamic Prayer Times plugin](https://github.com/pacmanbit/omarchy-prayer-times) (off by default; enable via `./install.sh --with-prayer` or `omarchy plugin add`).
- **Ready-to-Use Themes**: `nord` (default) and `black-sand`.
- **Clean Keybinding Overrides** (no duplicate shortcuts, using Omarchy 4.6's `o.rebind` / `o.bind`):
  - `SUPER + F` → Full width / Maximize (`maximized`)
  - `SUPER + ALT + F` → Full screen (`fullscreen`)
  - `SUPER + SHIFT + H` → Toggle HDR on focused monitor (`omarchy-toggle-hdr`)
  - `SUPER + R` → App Launcher (`rofi` / `hyprlauncher`, alongside Omarchy's `SUPER + SPACE` menu)
  - `Left Alt + Right Alt` → Toggle keyboard layout (`us` / `ara`)
  - Native Omarchy 4.6 defaults for Terminal (`SUPER + RETURN`), Browser (`SUPER + SHIFT + B`), File Manager (`SUPER + SHIFT + F`), and Menu (`SUPER + SPACE`).

  See **[KEYBINDS.md](KEYBINDS.md)** for the full keybindings reference.

---

## Quick Install (Both Fresh & Existing Systems)

```bash
git clone https://github.com/pacmanbit/omarchy-hyprland.git ~/Projects/omarchy-hyprland
cd ~/Projects/omarchy-hyprland
chmod +x install.sh uninstall.sh scripts/*.sh
./install.sh
```

The installer automatically asks whether you want **Fresh Install** or **Existing System**, or you can pass flags directly:

### 1. Fresh Arch Linux / Minimal Install
Installs dependencies (`hyprland`, `quickshell`, `xdg-terminal-exec`, `kitty`, `rofi`, `grim`, `slurp`, `wl-clipboard`, `qt6-imageformats`, Nerd Fonts, etc.), installs configs, updates shell `PATH`/`OMARCHY_PATH`, and activates the `nord` theme:

```bash
./install.sh --fresh
```

### 2. Existing Hyprland / Omarchy Setup (Safe Backup + Selective Merge)
Automatically backs up your existing `~/.config/hypr`, `~/.config/omarchy`, `~/.config/kitty/kitty.conf`, `~/.config/gtk-3.0/settings.ini`, and `~/.local/share/omarchy` into `~/.local/state/omarchy-hyprland-backups/<timestamp>/`, and lets you keep your current monitors/input/terminal:

```bash
./install.sh --existing
```

Non-interactive example keeping your existing monitors and input layout:

```bash
./install.sh --existing -y --keep-monitors --keep-input
```

### 3. Keybinds-Only Install (No Bar / Theme Changes)
If you only want the Hyprland keybindings (works on both **Omarchy Lua** `bindings.lua` and **standard `hyprland.conf`**):

```bash
./scripts/install-keybinds.sh
```

See [KEYBINDS.md](KEYBINDS.md) for `--lua`, `--conf`, and `--uninstall` options.

---

## Other Linux Distributions (Fedora, Debian/Ubuntu, Void, openSUSE, Nix)

On distros without native Omarchy, the bundled shell and CLI run in `$HOME/.local/` without requiring the Omarchy ISO. Requirements:
1. **Hyprland >= 0.54** (with Lua config support — tested on `0.57+`)
2. **Quickshell** (`quickshell` + `qt6-imageformats` for WebP/PNG wallpapers)
3. Standard Wayland utilities (`xdg-terminal-exec`, `kitty`, `python3`, `jq`, `curl`, `libnotify`, `grim`, `slurp`, `wl-clipboard`, `rofi`, `udiskie`)

`scripts/deps.sh` automatically detects `pacman` (`yay`/`paru`), `dnf`, `apt`, `xbps-install`, and `zypper`.
On non-systemd distros (Void, Artix, Alpine), `omarchy-launch-shell` automatically falls back from `systemd-cat` to logging in `~/.local/state/omarchy/shell.log`.

---

## Customization

### Optional: Islamic Prayer Times Widget
Islamic Prayer Times is **not installed by default**. To include it during setup:

```bash
./install.sh --with-prayer --prayer-city "Al-Karak" --prayer-country "Jordan" --prayer-method "JORDAN"
```

Or install it anytime later with:

```bash
omarchy plugin add https://github.com/pacmanbit/omarchy-prayer-times.git --enable --yes
```

### Monitors & Dual-Monitor HDR Preset
By default, `config/hypr/monitors.lua` uses universal auto-detection (`preferred`, `auto`, `scale = 1`).
If you want the included dual-monitor setup (`DP-1` 2560x1440@180Hz 10-bit + rotated `HDMI-A-1` 1920x1080@60Hz), run `./install.sh --dual-monitors` or copy `config/hypr/monitors.dual-hdr.example.lua` to `~/.config/hypr/monitors.lua`.

### Switching Themes
```bash
omarchy theme list
omarchy theme set black-sand
omarchy theme set nord
```

---

## Uninstall / Restore Backup

To restore your pre-install configs from the latest backup:

```bash
./uninstall.sh
```
