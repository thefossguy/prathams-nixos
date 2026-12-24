{
  serviceIdentifier,
  enp1s0f0np0IP ? "",
}:

{
  config,
  lib,
  pkgs,
  stablePkgs,
  nixosSystemConfig,
  ...
}:

{
  systemd = {
    services."${serviceIdentifier}" = {
      enable = true;
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      # TODO: after, requires, wants, before, etc.

      environment = {
        # Set it to empty to disable it
        VLLM_MEDIA_CACHE = "";
        # Disable the AoT compilation for the cache
        VLLM_USE_AOT_COMPILE = "0";
        VLLM_DISABLE_COMPILE_CACHE = "1";
        # No telemetry
        VLLM_NO_USAGE_STATS = "1";
        HF_HUB_OFFLINE = "1";
        # Paths
        VLLM_CONFIG_ROOT = "/var/lib/vllm";
        VLLM_CACHE_ROOT = "/var/cache/vllm";
      } // lib.attrsets.optionalAttrs (config.customOptions.socSupport.armSoc == "gb10") {
        # Distributed inference
        NCCL_SOCKET_IFNAME = builtins.concatStringsSep "," config.customOptions.connectX7Interfaces;
        GLOO_SOCKET_IFNAME = builtins.concatStringsSep "," config.customOptions.connectX7Interfaces;
        NCCL_IB_HCA = "rocep1s0f0,roceP2p1s0f0,rocep1s0f1,roceP2p1s0f1";
        # Force NCCL to use InfiniBand
        NCCL_IB_DISABLE = "0";
        # A cluster of GB10s without a switch don't need a network plugin for NCCL
        NCCL_NET_PLUGIN = "none";
        # A cluster of GB10s without a switch has a different topology so disable this
        NCCL_IB_MERGE_NICS = "0";
        # A cluster of GB10s without a switch has its own subnet
        NCCL_IB_SUBNET_AWARE_ROUTING = "1";
        # Details about the master node
        MASTER_ADDR = "192.168.1.1";
        MASTER_PORT = "29501";
        # Use the same CX7 interface's name
        VLLM_HOST_IP = enp1s0f0np0IP;
      };

      serviceConfig = {
        SyslogIdentifier = "%n";
        DynamicUser = true;
        Type = "exec";
        ExecStart = builtins.concatStringsSep " " [
          "exec" (lib.getExe pkgs.vllm) "serve" pkgs.fetched_GLM-5-3-Flash-NVFP4
        ];
      };
    };
  };
}
