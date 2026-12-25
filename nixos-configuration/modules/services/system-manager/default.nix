{
  config,
  lib,
  pkgs,
  stablePkgs,
  nixosSystemConfig,
  ...
}:

{
  imports = [
    ./caddy-server.nix
    ./custom-nixos-upgrade.nix
    ./disable-intel-pstate.nix
    ./ensure-local-static-ip.nix
    #./inference-glm-5-3-flash-nvfp4.nix
    ./navya-ci-node.nix
    ./navya-ci-server.nix
    ./nix-gc.nix
    ./reset-systemd-user-units.nix
    ./scheduled-reboots.nix
    ./update-qemu-firmware-paths.nix
    ./verify-nix-store-paths.nix
    ./z-upstream-services.nix
    ./zpool-maintainence-monthly.nix
    ./zpool-maintainence-weekly.nix
  ];
}
