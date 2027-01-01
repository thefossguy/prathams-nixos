{
  config,
  lib,
  pkgs,
  stablePkgs,
  nixosSystemConfig,
  ...
}:

{
  imports = [ ./hardware-configuration.nix ];

  boot = {
    blacklistedKernelModules = [ "snd_hda_codec_hdmi" ]; # we no wants sound over HDMI
    extraModprobeConfig = "options kvm_intel nested=1";
    kernelModules = [
      "ch341"
      "hid_magicmouse"
      "rfcomm"
      "snd_hrtimer"
      "snd_seq_dummy"
      "uhid"
    ];
  };

  environment.systemPackages = with pkgs; [
    nix-eval-jobs
    sandboxed-pi-coding-agent
  ];

  # TODO: Remove this on a fresh install
  # Enable kwallet because that was used in my last setup with hyprland.
  security.pam.services.login.kwallet.enable = true;

  customOptions = {
    displayServer.guiSession = "cosmic";
    enableYubikeySupport = true;
    gpuSupport = [ "intel" ];
    virtualisation.enable = true;
    virtualisation.enableVirtualBridge = lib.mkForce false;
    x86CpuVendor = "intel";
  };
}
