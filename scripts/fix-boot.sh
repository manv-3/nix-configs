#!/usr/bin/env bash
set -e

echo "==> Setting Linux Boot Manager (systemd-boot) as primary EFI boot option..."
nix-shell -p efibootmgr --run "efibootmgr -o 0001,0002,2001,2002,2003"

echo "==> Updating /etc/nixos/configuration.nix..."
cp /home/ms/configuration.nix /etc/nixos/configuration.nix

echo "==> Rebuilding NixOS configuration..."
nixos-rebuild switch

echo "==> Verifying current EFI Boot Order:"
nix-shell -p efibootmgr --run "efibootmgr"

echo "==> Done! systemd-boot will now be the default bootloader on startup."
