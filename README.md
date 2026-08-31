# My NixOS Configuration

This repository contains my personal NixOS configurations. You can use it to replicate my setup on your own machine.

## What's included
- GNOME Desktop Environment and Hyprland (Wayland)
- PipeWire for Audio
- Tools: NodeJS, VSCode, Spotify, Kitty, Git, Vim, Wget, Docker
- Custom RGB configuration (`alg-rgb.nix`)

## How to install

**Warning:** Be careful when replacing your `hardware-configuration.nix`. It contains specific partition UUIDs for my hardware. You should generate your own hardware config instead of blindly copying mine.

1. **Clone this repository:**
   ```bash
   git clone <https://github.com/manv-3/nix-config> ~/nixos-config
   cd ~/nixos-config
   ```

2. **Generate your hardware configuration (if installing on a new machine):**
   ```bash
   sudo nixos-generate-config --dir ./
   ```
   *This will create or overwrite `hardware-configuration.nix` with your machine's hardware settings.*

3. **Apply the configuration:**
   Copy the files to `/etc/nixos/`:
   ```bash
   sudo cp *.nix /etc/nixos/
   ```

4. **Rebuild NixOS:**
   ```bash
   sudo nixos-rebuild switch
   ```

Enjoy!
