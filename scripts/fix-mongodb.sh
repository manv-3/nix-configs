#!/usr/bin/env bash
sed -i '/programs.nix-ld.enable = true;/a \
\
  nixpkgs.overlays = [\
    (final: prev: {\
      mongodb-compass = prev.mongodb-compass.overrideAttrs (old: {\
        buildCommand = builtins.replaceStrings\
          [ "wrapGAppsHook $out/bin/mongodb-compass" ]\
          [ "output=out wrapGAppsHook" ]\
          old.buildCommand;\
      });\
    })\
  ];\
' /etc/nixos/configuration.nix
