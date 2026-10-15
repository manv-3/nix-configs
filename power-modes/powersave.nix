# ───────────────────────────────────────────────────────────────
# Power-Save Mode  –  Max battery life, dGPU OFF
# ───────────────────────────────────────────────────────────────
# Activate: sudo nixos-rebuild switch --specialisation powersave
# ───────────────────────────────────────────────────────────────
{ config, lib, pkgs, ... }:

{
  # ── CPU: Intel P-State – power-saver ──────────────────────────
  boot.kernelParams = lib.mkAfter [
    "intel_pstate=active"
  ];

  powerManagement.cpuFreqGovernor = lib.mkForce "powersave";

  # Disable turbo boost to cut power draw & thermals
  systemd.services.disable-turbo = {
    description = "Disable Intel Turbo Boost for power saving";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo 1 > /sys/devices/system/cpu/intel_pstate/no_turbo'";
      RemainAfterExit = true;
    };
  };

  # Cap the maximum P-State to 60 % (keeps the CPU cool & sipping power)
  systemd.services.cap-cpu-pstate = {
    description = "Cap Intel P-State max frequency to 60%";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo 60 > /sys/devices/system/cpu/intel_pstate/max_perf_pct'";
      RemainAfterExit = true;
    };
  };

  # ── NVIDIA GPU: completely powered off ────────────────────────
  # Use PRIME reverse-sync OFF + udev rule to cut power via ACPI
  hardware.nvidia = {
    powerManagement.enable = lib.mkForce true;
    powerManagement.finegrained = lib.mkForce true;

    prime = {
      offload.enable = lib.mkForce true;
      offload.enableOffloadCmd = lib.mkForce false;  # no point exposing the cmd
    };
  };

  # Runtime PM: tell the kernel to aggressively auto-suspend the dGPU
  services.udev.extraRules = ''
    # Auto-suspend the NVIDIA dGPU when idle (PCI bus 01:00.0)
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", ATTR{power/control}="auto"
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", ATTR{power/control}="auto"
  '';

  # ── Power-profiles-daemon ─────────────────────────────────────
  services.power-profiles-daemon.enable = lib.mkForce true;

  systemd.services.set-power-profile = {
    description = "Set power-profiles-daemon to power-saver";
    after = [ "power-profiles-daemon.service" ];
    wants = [ "power-profiles-daemon.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set power-saver";
      RemainAfterExit = true;
    };
  };

  # ── Kernel: aggressive power-saving tunables ──────────────────
  boot.kernel.sysctl = {
    # Flush dirty pages more eagerly → disk can sleep sooner
    "vm.dirty_ratio" = 5;
    "vm.dirty_background_ratio" = 3;
    # Prefer reclaiming pages over swapping
    "vm.swappiness" = 80;
    # Laptop mode: defer disk writes by 10 s
    "vm.laptop_mode" = 5;
  };

  # ── NMI watchdog off (saves a tiny bit of power) ──────────────
  boot.kernel.sysctl."kernel.nmi_watchdog" = 0;

  # ── Audio power-saving ────────────────────────────────────────
  boot.extraModprobeConfig = ''
    options snd_hda_intel power_save=1
  '';
}
