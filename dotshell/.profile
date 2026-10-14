# ~/.profile: executed by the command interpreter for login shells.

# Add ~/.local/bin to PATH if it exists and is not already in PATH
if [ -d "$HOME/.local/bin" ]; then
    case ":$PATH:" in
        *":$HOME/.local/bin:"*) ;;
        *) export PATH="$HOME/.local/bin:$PATH" ;;
    esac
fi

# VA-API Hardware Video Acceleration
export LIBVA_DRIVER_NAME=iHD
export LIBVA_DRIVERS_PATH="$HOME/.local/lib/dri"
export MOZ_ENABLE_WAYLAND=1
export MOZ_DRM_DEVICE=/dev/dri/by-path/pci-0000:00:02.0-render
