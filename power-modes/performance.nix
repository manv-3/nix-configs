# ───────────────────────────────────────────────────────────────
# Performance Mode  –  Max performance WHEN needed, cool at idle
# ───────────────────────────────────────────────────────────────
# Uses Intel HWP (Hardware P-States) to dynamically scale.
# CPU ramps to full speed instantly under load but clocks down
# when idle — so you get peak performance without cooking at 70°C
# doing nothing.
#
# Activate: sudo powermode performance
# ───────────────────────────────────────────────────────────────
{ config, lib, pkgs, ... }:

{
  # ── CPU: Intel P-State with HWP dynamic scaling ───────────────
  boot.kernelParams = lib.mkAfter [
    "intel_pstate=active"
  ];

  # "powersave" governor + intel_pstate = HWP dynamic scaling
  # This does NOT mean slow — it means the CPU scales between
  # min and max frequency based on demand. With the "performance"
  # power-profile below, HWP biases aggressively towards max.
  powerManagement.cpuFreqGovernor = lib.mkForce "powersave";

  # Turbo boost ON + uncapped P-State = full speed under load
  systemd.services.perf-cpu-tunables = {
    description = "Performance mode: enable turbo, uncap P-State, set HWP to performance";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.bash}/bin/bash -c '${builtins.concatStringsSep " && " [
        "echo 0 > /sys/devices/system/cpu/intel_pstate/no_turbo"
        "echo 100 > /sys/devices/system/cpu/intel_pstate/max_perf_pct"
        # Set HWP energy-performance preference to "performance" on all cores
        "for f in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do echo performance > \"$f\" 2>/dev/null || true; done"
      ]}'";
    };
  };

  # ── NVIDIA GPU: fully powered, always available ───────────────
  hardware.nvidia = {
    powerManagement.enable = lib.mkForce false;
    powerManagement.finegrained = lib.mkForce false;

    prime = {
      offload.enable = lib.mkForce true;
      offload.enableOffloadCmd = lib.mkForce true;
    };
  };

  # ── Power-profiles-daemon → performance ───────────────────────
  services.power-profiles-daemon.enable = lib.mkForce true;

  systemd.services.set-power-profile = {
    description = "Set power-profiles-daemon to performance";
    after = [ "power-profiles-daemon.service" ];
    wants = [ "power-profiles-daemon.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance";
      RemainAfterExit = true;
    };
  };

  # ── Kernel: schedulers & writeback tuned for throughput ───────
  boot.kernel.sysctl = {
    # Larger dirty-page window → fewer but bigger disk flushes
    "vm.dirty_ratio" = 40;
    "vm.dirty_background_ratio" = 10;
  };

  # ── Swap pressure lowered (keep things in RAM) ────────────────
  boot.kernel.sysctl."vm.swappiness" = 10;
}
