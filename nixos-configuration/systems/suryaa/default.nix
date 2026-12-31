{
  config,
  lib,
  pkgs,
  stablePkgs,
  nixosSystemConfig,
  ...
}:

let
  mkCX7 = import ../../../functions/mk-cx7-iface.nix;
in

{
  imports = [
    ./hardware-configuration.nix
  ];

  systemd.network.networks = {
    # enp1s0f0np0
    "11-enx30c599b9ea5c" =
      (mkCX7 {
        ifaceName = "enx30c599b9ea5c";
        ifaceMACAddress = "30:c5:99:b9:ea:5c";
        ifaceAddress = "192.168.4.1/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.2.0/24";
            Gateway = "192.168.4.2";
          }
        ];
      };
    # enP2p1s0f0np0
    "11-enx30c599b9ea60" =
      (mkCX7 {
        ifaceName = "enx30c599b9ea60";
        ifaceMACAddress = "30:c5:99:b9:ea:60";
        ifaceAddress = "192.168.5.1/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.3.0/24";
            Gateway = "192.168.5.2";
          }
        ];
      };
    # enp1s0f1np1
    "11-enx30c599b9ea5d" = mkCX7 {
      ifaceName = "enx30c599b9ea5d";
      ifaceMACAddress = "30:c5:99:b9:ea:5d";
      ifaceAddress = "192.168.0.2/24";
    };
    # enP2p1s0f1np1
    "11-enx30c599b9ea61" = mkCX7 {
      ifaceName = "enx30c599b9ea61";
      ifaceMACAddress = "30:c5:99:b9:ea:61";
      ifaceAddress = "192.168.1.2/24";
    };
  };

  networking.networkmanager.unmanaged = [
    "interface-name:enx30c599b9ea5c"
    "mac:30:c5:99:b9:ea:5c"

    "interface-name:enx30c599b9ea60"
    "mac:30:c5:99:b9:ea:60"

    "interface-name:enx30c599b9ea5d"
    "mac:30:c5:99:b9:ea:5d"

    "interface-name:enx30c599b9ea61"
    "mac:30:c5:99:b9:ea:61"
  ];

  customOptions = {
    etcMachineID = "f29a2b70c0e8411aaf9432c3be2b5d6d";
    persistence.enable = true;
    socSupport.armSoc = "gb10";
    connectX7Interfaces = [
      "enx30c599b9ea5c"
      "enx30c599b9ea60"
      "enx30c599b9ea5d"
      "enx30c599b9ea61"
    ];
  };
}
