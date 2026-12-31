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
    "11-enx30c599b9ea65" = mkCX7 {
      ifaceName = "enx30c599b9ea65";
      ifaceMACAddress = "30:c5:99:b9:ea:65";
      ifaceAddress = "192.168.2.2/24";
    };
    # enP2p1s0f0np0
    "11-enx30c599b9ea69" = mkCX7 {
      ifaceName = "enx30c599b9ea69";
      ifaceMACAddress = "30:c5:99:b9:ea:69";
      ifaceAddress = "192.168.3.2/24";
    };
    # enp1s0f1np1
    "11-enx30c599b9ea66" =
      (mkCX7 {
        ifaceName = "enx30c599b9ea66";
        ifaceMACAddress = "30:c5:99:b9:ea:66";
        ifaceAddress = "192.168.4.2/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.0.0/24";
            Gateway = "192.168.4.1";
          }
        ];
      };
    # enP2p1s0f1np1
    "11-enx30c599b9ea6a" =
      (mkCX7 {
        ifaceName = "enx30c599b9ea6a";
        ifaceMACAddress = "30:c5:99:b9:ea:6a";
        ifaceAddress = "192.168.5.2/24";
      })
      // {
        routes = [
          {
            Destination = "192.168.1.0/24";
            Gateway = "192.168.5.1";
          }
        ];
      };
  };

  networking.networkmanager.unmanaged = [
    "interface-name:enx30c599b9ea65"
    "mac:30:c5:99:b9:ea:65"

    "interface-name:enx30c599b9ea69"
    "mac:30:c5:99:b9:ea:69"

    "interface-name:enx30c599b9ea66"
    "mac:30:c5:99:b9:ea:66"

    "interface-name:enx30c599b9ea6a"
    "mac:30:c5:99:b9:ea:6a"
  ];

  customOptions = {
    etcMachineID = "f96df5edf2eb40a78ca664a6bee83de2";
    persistence.enable = true;
    socSupport.armSoc = "gb10";
    connectX7Interfaces = [
      "enx30c599b9ea65"
      "enx30c599b9ea69"
      "enx30c599b9ea66"
      "enx30c599b9ea6a"
    ];
  };
}
