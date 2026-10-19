# Personal NixOS & Desktop Configuration

Modular, performance-tuned NixOS setup with Hyprland (Wayland), Quickshell dynamic desktop bars, dedicated GPU offload workflows, and power-profile specialisations.

---

## Architecture Overview

- **OS / Distribution:** NixOS (Unstable / 26.05)
- **Init & Boot:** `systemd-boot` (retaining max 3 generations to safeguard small EFI partitions)
- **Compositor & Wayland:** Hyprland (locked to native 1080p @ 144Hz, VRR tearing disabled, 144Hz cursor refresh, direct scanout)
- **Desktop Shell:** [Quickshell](https://quickshell.outfoxxed.me/) with **Lotus Shell** dynamic island & widgets, plus fast-switchable presets
- **Graphics & Video Acceleration:**
  - Hybrid Intel UHD Graphics + NVIDIA GeForce RTX 3050 Laptop GPU
  - Intel VA-API (`intel-media-driver` / `iHD`) configured system-wide for smooth, efficient hardware video decoding
  - NVIDIA Prime render offload for high-performance apps and games
- **Audio:** PipeWire + WirePlumber + Cava audio visualizer
- **Peripherals:** OpenTabletDriver with Gaomon S620 tablet calibration and bindings
- **Virtualization:** VirtualBox host with `vboxusers` group integration

---

## Repository Structure

```
├── configuration.nix          # Core NixOS system specification
├── hardware-configuration.nix # Target machine hardware definitions & disk UUIDs
├── alg-rgb.nix                # RGB device controls and configuration
├── power-modes/               # NixOS specialisation profiles
│   ├── performance.nix        # Unthrottled GPU/CPU profile
│   ├── powersave.nix          # Battery-optimized profile
│   └── powermode              # Interactive / CLI switcher utility
├── dotconfig/                 # XDG .config dotfiles
│   ├── hypr/                  # Hyprland configs, monitors, bindings, shaders & scripts
│   ├── quickshell/            # Lotus Shell QML widgets, island, and services
│   ├── kitty/                 # Kitty terminal colors and font styling
│   ├── rofi/                  # Application launcher & switcher themes
│   ├── btop/                  # Resource monitor layout, themes, and CUDA support
│   ├── cava/                  # Audio spectrum shaders and themes
│   ├── OpenTabletDriver/      # Drawing tablet mappings and plugins
│   ├── gtk-3.0/ & gtk-4.0/    # Dark mode themes and CSS overrides
│   ├── nvtop/                 # NVTOP GPU monitor color theme
│   ├── swappy/                # Swappy screenshot annotation config
│   └── htop/                  # Htop layout configuration
├── dotshell/                  # User shell environment files
│   ├── .bashrc                # VA-API hardware acceleration exports and PATH setup
│   ├── .profile               # Wayland environment variables
│   └── .zshrc                 # Aliases (neobean Neovim) and local environment
└── bin/                       # Custom executable wrappers
    ├── btop                   # GPU-enabled btop launcher with OpenGL driver library path
    └── firefox                # NVIDIA Prime offloaded Firefox wrapper with NVDEC VA-API
```

---

## Power Modes (Specialisations)

The system includes two NixOS specialisations switchable at runtime without rebooting:

| Mode | Command | Characteristics |
|------|---------|-----------------|
| **Performance** | `sudo powermode performance` | Full discrete GPU power, unconstrained CPU governors |
| **Powersave** | `sudo powermode powersave` | Integrated GPU priority, aggressive CPU frequency scaling |

Switch directly with the built-in `powermode` command:
```bash
sudo powermode performance
# or
sudo powermode powersave
```

---

## Installation & Deployment

### 1. Fresh Machine Setup
```bash
git clone https://github.com/manv-3/nix-configs.git ~/nixos-config
cd ~/nixos-config
```

### 2. Generate Hardware Config
Do not overwrite your hardware config with an external machine's UUIDs:
```bash
sudo nixos-generate-config --dir ./
```

### 3. Deploy System Configuration
```bash
sudo cp -r configuration.nix alg-rgb.nix hardware-configuration.nix power-modes /etc/nixos/
sudo nixos-rebuild switch
```

### 4. Deploy User Dotfiles & Scripts
```bash
# Link or copy dotconfigs
mkdir -p ~/.config ~/.local/bin
cp -r dotconfig/* ~/.config/
cp dotshell/.bashrc ~/.bashrc
cp dotshell/.profile ~/.profile
cp dotshell/.zshrc ~/.zshrc
cp bin/* ~/.local/bin/
chmod +x ~/.local/bin/*
```
