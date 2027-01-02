{
  config,
  lib,
  pkgs,
  stablePkgs,
  nixosSystemConfig,
  ...
}:

let
  unitIdentifier = "inference-glm-53";
  inferenceConfig = {
    port = 8080;
    enp1s0f0np0IP = inferenceConfig.enp1s0f0np0IPs.${config.networking.hostName} or null;
    enp1s0f0np0IPs = {
      surya = "192.168.0.1";
      suryaa = "192.168.4.1";
      suryaaa = "192.168.2.2";
    };
    glooSocketIfname = inferenceConfig.glooSocketIfnames.${config.networking.hostName} or null;
    glooSocketIfnames = {
      surya = "enx30c599b9f623";
      suryaa = "enx30c599b9ea5d";
      suryaaa = "enx30c599b9ea66";
    };
    isMasterNode = config.networking.hostName == "surya";
    masterPort = 29501;
    nNodes = 3;
    nodeRank =
      {
        surya = 0;
        suryaa = 1;
        suryaaa = 2;
      }
      .${config.networking.hostName} or null;
    pipelineParallelSize = 3;
    tensorParallelSize = 1;
    vllmPort = 8000;
  };
  modelSet = {
    blockSize = 64;
    maxModelLen = 1048576;
    maxNumSeqs = 9;
    modelWeights = pkgs.fetched_GLM-5-3-Flash-NVFP4;
    reasoningParser = "glm45";
    servedModelName = "glm-5.3-flash-nvfp4";
    speculativeConfig = [ ]; # TODO
    toolCallParser = "glm47";
  };
in

lib.mkIf (config.customOptions.socSupport.armSoc == "gb10") {
  systemd = {
    services = {
      "${unitIdentifier}" = {
        description = "Inference service for ${modelSet.servedModelName}";
        enable = true;
        wantedBy = [ "multi-user.target" ];
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];

        environment = {
          # Set it to empty to disable it
          VLLM_MEDIA_CACHE = "";
          # Persist the artifacts as the result of AoT compilation
          VLLM_USE_AOT_COMPILE = "1";
          TRITON_CACHE_DIR = "${config.systemd.services."${unitIdentifier}".environment.HOME}/.triton";
          # Timeouts
          VLLM_ENGINE_READY_TIMEOUT_S = "3600";
          # No telemetry
          VLLM_NO_USAGE_STATS = "1";
          HF_HUB_OFFLINE = "1";
          # Paths
          HOME = "/var/lib/vllm";
          HF_HOME = "/var/cache/vllm/huggingface";
          VLLM_CONFIG_ROOT = "/var/lib/vllm";
          XDG_CACHE_HOME = "/var/cache/vllm";
          VLLM_CACHE_ROOT = "/var/cache/vllm";
          # Distributed inference
          NCCL_SOCKET_IFNAME = builtins.concatStringsSep "," config.customOptions.connectX7Interfaces;
          GLOO_SOCKET_IFNAME = inferenceConfig.glooSocketIfname;
          NCCL_IB_HCA = "rocep1s0f0,roceP2p1s0f0,rocep1s0f1,roceP2p1s0f1";
          # Force NCCL to use InfiniBand
          #NCCL_IB_DISABLE = "0";
          # A cluster of GB10s without a switch don't need a network plugin for NCCL
          NCCL_NET_PLUGIN = "none";
          # A cluster of GB10s without a switch has a different topology so disable this
          NCCL_IB_MERGE_NICS = "0";
          # A cluster of GB10s without a switch has its own subnet
          NCCL_IB_SUBNET_AWARE_ROUTING = "1";
          # NCCL magic
          NCCL_IB_GID_INDEX = "3";
          # Use the same CX7 interface's name
          VLLM_HOST_IP = inferenceConfig.enp1s0f0np0IP;
          NCCL_DEBUG = "TRACE"; # TODO: Debugging, remove later
          NCCL_DEBUG_SYS = "INIT,NET"; # TODO: Debugging, remove later
          NCCL_IB_DISABLE = "1"; # TODO: Debugging, (set it back to 0) remove later
        };

        serviceConfig = {
          SyslogIdentifier = "%n";
          Type = "exec";

          CacheDirectory = "vllm";
          DeviceAllow = [
            "/dev/nvidiactl rw"
            "/dev/nvidia-uvm rw"
            "/dev/nvidia-uvm-tools rw"
            "/dev/nvidia0 rw"
          ];
          DevicePolicy = "closed";
          DynamicUser = true;
          ExecPaths = [
            "/nix/store"
            config.systemd.services."${unitIdentifier}".environment.HOME
            config.systemd.services."${unitIdentifier}".environment.TRITON_CACHE_DIR
          ];
          IPAddressAllow = [
            "localhost"
            "192.168.0.0/16"
          ]
          ++ lib.lists.optionals inferenceConfig.isMasterNode [
            # TODO: use a variable to store the value of LAN IP range
            "10.0.0.0/24"
          ];
          IPAddressDeny = "any";
          LimitCORE = 0;
          LimitMEMLOCK = "infinity";
          LockPersonality = true;
          MemoryMax = "112G";
          NoExecPaths = [ "/" ];
          NoNewPrivileges = true;
          PrivateDevices = false;
          PrivateIPC = true;
          PrivateNetwork = false;
          PrivateTmp = true;
          ProtectControlGroups = true;
          ProtectHome = "tmpfs";
          ProtectHostname = true;
          ProtectKernelLogs = true;
          ProtectKernelModules = true;
          ProtectKernelTunables = true;
          ProtectProc = "invisible";
          ProtectSystem = "strict";
          ReadWritePaths = [ "/dev/shm" ];
          Restart = "on-failure";
          RestartSec = "10";
          RestrictAddressFamilies = [
            "AF_INET"
            "AF_INET6"
            "AF_NETLINK"
            "AF_UNIX"
          ];
          RestrictNamespaces = true;
          RestrictNetworkInterfaces = [ "lo" ] ++ config.customOptions.connectX7Interfaces;
          RestrictRealtime = true;
          RestrictSUIDSGID = true;
          RuntimeDirectory = "vllm";
          StateDirectory = [
            "vllm"
            "vllm/.triton"
          ];
          SupplementaryGroups = [ "video" ];
          SystemCallArchitectures = "native";
          SystemCallErrorNumber = "EPERM";
          SystemCallFilter = [
            "@system-service"
            "~@privileged"
            "~io_uring_setup"
          ];
          TasksMax = 4096;

          ExecStart = builtins.concatStringsSep " " (
            [
              (lib.getExe pkgs.vllm)
              "serve"
              modelSet.modelWeights

              "--distributed-executor-backend"
              "mp"
              "--gpu-memory-utilization"
              "0.873"
              "--enable-chunked-prefill"
              "--enable-prefix-caching"
              "--async-scheduling"
              "--enable-auto-tool-choice"
              "--master-addr"
              inferenceConfig.enp1s0f0np0IPs.surya
              "--master-port"
              (builtins.toString inferenceConfig.masterPort)
              "--enable-expert-parallel"
              "--enable-ep-weight-filter"
              "--limit-mm-per-prompt"
              "'{\"image\": 0, \"video\": 0}'"

              # e.g. `glm-5.3-flash`
              "--served-model-name"
              modelSet.servedModelName
              # `jq '.text_config.max_position_embeddings' config.json`
              "--max-model-len"
              (builtins.toString modelSet.maxModelLen)
              "--max-num-seqs"
              (builtins.toString modelSet.maxNumSeqs)
              # Splits KV cache into blocks of X size
              "--block-size"
              (builtins.toString modelSet.blockSize)
              "--tool-call-parser"
              modelSet.toolCallParser
              "--reasoning-parser"
              modelSet.reasoningParser
              "--nnodes"
              (builtins.toString inferenceConfig.nNodes)
              "--node-rank"
              (builtins.toString inferenceConfig.nodeRank)
              "--tensor-parallel-size"
              (builtins.toString inferenceConfig.tensorParallelSize)
              "--pipeline-parallel-size"
              (builtins.toString inferenceConfig.pipelineParallelSize)
            ]
            ++ modelSet.speculativeConfig
            ++ (
              if inferenceConfig.isMasterNode then
                [
                  "--host"
                  "127.0.0.1"
                  "--port"
                  (builtins.toString inferenceConfig.vllmPort)
                ]
              else
                [ "--headless" ]
            )
          );
        }
        // lib.attrsets.optionalAttrs inferenceConfig.isMasterNode {
          TimeoutStartSec = 3600;
          ExecStartPost = "${pkgs.writeShellScript "exec-start-post.sh" ''
            while true; do
                if echo >/dev/tcp/127.0.0.1/${builtins.toString inferenceConfig.vllmPort} 2>/dev/null; then
                     echo 'connected'
                     exit 0
                else
                    sleep 1
                fi
            done
            exit 1
          ''}";
        };
      };
    }
    // lib.attrsets.optionalAttrs inferenceConfig.isMasterNode {
      "${unitIdentifier}-api-proxy" = {
        enable = true;
        description = "Socket-activated proxy for the inference of ${modelSet.servedModelName}";
        requires = [
          "${unitIdentifier}-api.socket"
          "${unitIdentifier}.service"
        ];
        after = [
          "${unitIdentifier}-api.socket"
          "${unitIdentifier}.service"
        ];

        serviceConfig = {
          Type = "simple";
          ExecStart = "${pkgs.systemd}/lib/systemd/systemd-socket-proxyd 127.0.0.1:${builtins.toString inferenceConfig.vllmPort}";

          DynamicUser = true;
          NoNewPrivileges = true;
          PrivateTmp = true;
          ProtectHome = true;
          ProtectSystem = "strict";
          Restart = "on-failure";
          RestartSec = 5;
          RestrictAddressFamilies = [
            "AF_INET"
            "AF_UNIX"
          ];
          RestrictNetworkInterfaces = [
            "lo"
            nixosSystemConfig.coreConfig.primaryNetIface
          ];
        };
      };
    };
    sockets = lib.attrsets.optionalAttrs inferenceConfig.isMasterNode {
      "${unitIdentifier}-api" = {
        enable = true;
        description = "vLLM API socket for the inference of ${modelSet.servedModelName}, accepting ${nixosSystemConfig.coreConfig.primaryNetIface} only";
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];
        wantedBy = [ "sockets.target" ];
        listenStreams = [ "${nixosSystemConfig.coreConfig.ipv4Address}:${builtins.toString inferenceConfig.port}" ];
        socketConfig = {
          Accept = false;
          BindToDevice = nixosSystemConfig.coreConfig.primaryNetIface;
          FreeBind = true;
          Service = "${unitIdentifier}-api-proxy.service";
        };
      };
    };
  };

  networking.firewall = {
    trustedInterfaces = config.customOptions.connectX7Interfaces;
    interfaces."${nixosSystemConfig.coreConfig.primaryNetIface}".allowedTCPPorts =
      lib.lists.optionals inferenceConfig.isMasterNode
        [ inferenceConfig.port ];
  };
}
