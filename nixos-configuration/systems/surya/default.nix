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
    "11-enx30c599b9f623" =
      (mkCX7 {
        ifaceName = "enx30c599b9f623";
        ifaceMACAddress = "30:c5:99:b9:f6:23";
        ifaceAddress = "192.168.0.1/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.4.0/24";
            Gateway = "192.168.0.2";
          }
        ];
      };
    # enP2p1s0f0np0
    "11-enx30c599b9f627" =
      (mkCX7 {
        ifaceName = "enx30c599b9f627";
        ifaceMACAddress = "30:c5:99:b9:f6:27";
        ifaceAddress = "192.168.1.1/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.5.0/24";
            Gateway = "192.168.1.2";
          }
        ];
      };
    # enp1s0f1np1
    "11-enx30c599b9f624" = mkCX7 {
      ifaceName = "enx30c599b9f624";
      ifaceMACAddress = "30:c5:99:b9:f6:24";
      ifaceAddress = "192.168.2.1/24";
    };
    # enP2p1s0f1np1
    "11-enx30c599b9f628" = mkCX7 {
      ifaceName = "enx30c599b9f628";
      ifaceMACAddress = "30:c5:99:b9:f6:28";
      ifaceAddress = "192.168.3.1/24";
    };
  };

  networking.networkmanager.unmanaged = [
    "interface-name:enx30c599b9f623"
    "mac:30:c5:99:b9:f6:23"

    "interface-name:enx30c599b9f627"
    "mac:30:c5:99:b9:f6:27"

    "interface-name:enx30c599b9f624"
    "mac:30:c5:99:b9:f6:24"

    "interface-name:enx30c599b9f628"
    "mac:30:c5:99:b9:f6:28"
  ];

  customOptions = {
    etcMachineID = "f0c320c83e6f45f1ba1df172c48058c7";
    persistence.enable = true;
    socSupport.armSoc = "gb10";
    connectX7Interfaces = [
      "enx30c599b9f623"
      "enx30c599b9f627"
      "enx30c599b9f624"
      "enx30c599b9f628"
    ];
  };
}
