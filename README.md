# Personal NixOS & Desktop Configuration

Complete, modular NixOS system and user environment backup with Hyprland (Wayland), Quickshell, dedicated GPU offload wrappers, power-profile specialisations, and desktop application tweaks.

> For the standalone, portable multi-shell collection without machine-specific NixOS configs, see [manv-3-nix-configs](https://github.com/manv-3/manv-3-nix-configs).

---

## Architecture Overview

- **OS / Distribution:** NixOS (Unstable / 26.05)
- **Init & Boot:** `systemd-boot` (retaining max 3 generations to safeguard small EFI partitions)
- **Compositor & Wayland:** Hyprland (locked to native 1080p @ 144Hz, VRR tearing disabled, 144Hz cursor refresh, direct scanout)
- **Desktop Shell:** [Quickshell](https://quickshell.outfoxxed.me/) with **Lotus Shell** dynamic island & widgets, plus fast-switchable presets
- **Graphics & Video Acceleration:**
  - Hybrid Intel UHD Graphics + NVIDIA GeForce RTX 3050 Laptop GPU
  - Intel VA-API (`intel-media-driver` / `iHD`) via `~/.local/lib/dri` (`bin/setup-vaapi-dri.sh`)
  - NVIDIA Prime render offload wrapper for Firefox (`bin/firefox` + `dotlocal/share/applications/firefox.desktop`)
- **Audio & Visualization:** PipeWire + WirePlumber + Cava shaders + EasyEffects
- **Peripherals:** OpenTabletDriver with Gaomon S620 calibration and plugins
- **Virtualization:** Docker + VirtualBox host (`vboxusers`)
- **Editors & Tools:** VS Code settings/extensions, Neobean Neovim custom keymaps & cheatsheet, OBS Studio profiles, `btop` (CUDA), `nvtop`, `htop`, `swappy`, `fuzzel`, `qtengine`

---

## Repository Structure

```
├── configuration.nix          # Core NixOS system specification
├── hardware-configuration.nix # Target machine hardware definitions & disk UUIDs
├── alg-rgb.nix                # RGB device controls and configuration
├── power-modes/               # NixOS specialisation profiles & CLI switcher
├── dotconfig/                 # XDG ~/.config backups (hypr, quickshell, kitty, rofi, btop,
│                              # cava, htop, nvtop, swappy, gtk-3.0, gtk-4.0, qtengine, fuzzel,
│                              # cartoon-shell, illogical-impulse, OpenTabletDriver, systemd/user,
│                              # Code, obs-studio, nvim-neobean, wal)
├── dotshell/                  # .bashrc, .bash_profile, .profile, .zshrc, .gtkrc-2.0
├── doticons/                  # ~/.icons/default/index.theme (Adwaita cursor fallback)
├── dotlocal/                  # ~/.local/share/applications/firefox.desktop
├── dconf/                     # dconf dump (GTK/GNOME dark-mode & file-chooser settings)
├── neovim-learn/              # Neobean shortcuts cheatsheet (md, typ, pdf, png)
├── bin/                       # Custom wrappers (btop, firefox, setup-vaapi-dri.sh)
└── scripts/                   # NixOS recovery helpers (fix-boot.sh, fix-mongodb.sh)
```

---

## Power Modes (Specialisations)

```bash
sudo powermode performance
sudo powermode powersave
```

---

## Full Restore Guide

### 1. System Configuration
```bash
git clone https://github.com/manv-3/nix-configs.git ~/nixos-config
cd ~/nixos-config
sudo nixos-generate-config --dir ./   # Only if installing on new hardware
sudo cp -r configuration.nix alg-rgb.nix hardware-configuration.nix power-modes /etc/nixos/
sudo nixos-rebuild switch
```

### 2. User Dotfiles, Wrappers & Services
```bash
mkdir -p ~/.config ~/.local/bin ~/.local/share/applications ~/.icons
cp -r dotconfig/* ~/.config/
cp dotshell/.bashrc dotshell/.bash_profile dotshell/.profile dotshell/.zshrc dotshell/.gtkrc-2.0 ~/
cp -r doticons/* ~/.icons/
cp -r dotlocal/share/applications/* ~/.local/share/applications/
cp -r neovim-learn ~/
cp bin/* ~/.local/bin/
chmod +x ~/.local/bin/*

# Recreate ~/.local/lib/dri symlinks for Intel iHD VA-API
~/.local/bin/setup-vaapi-dri.sh

# Restore GNOME/GTK dark mode & Nautilus dconf preferences
dconf load / < dconf/gnome-interface.ini

# Enable clipboard wipe on logout
systemctl --user daemon-reload
systemctl --user enable cliphist-wipe.service

# Optional: restore custom Neobean keymaps after cloning linkarzu/dotfiles-latest
cp dotconfig/nvim-neobean/keymaps.lua ~/.config/linkarzu/dotfiles-latest/neovim/neobean/lua/config/keymaps.lua
```
