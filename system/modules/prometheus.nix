{
  config,
  pkgs,
  lib,
  ...
}:
let
  # TODO move to global config somehow
  promListenAddress = "10.42.69.14";
  promInterface = "wg-msi";
  promWgServiceName = "wg-quick-${promInterface}.service";

  # Waits before WireGuard creates an interface to bind to
  configureSystemd = name: {
    "prometheus-${name}" = {
      after = [ promWgServiceName ];
      bindsTo = [ promWgServiceName ];
    };
  };
in
{
  networking.firewall.interfaces."${promInterface}".allowedTCPPorts = [
    9000
    9001
    9002
  ];

  systemd.services = lib.mergeAttrsList (
    map configureSystemd [
      "node-exporter"
      # "nvidia-gpu-exporter"
      "smartctl-exporter"
    ]
  );

  services.prometheus.exporters = {
    node = {
      enable = true;
      listenAddress = promListenAddress;
      port = 9000;
      # nix-shell -p prometheus-node-exporter --run "node_exporter --help"
      enabledCollectors = [
        "wifi"
      ];
      disabledCollectors = [
        "systemd"
        "softirqs"
        "ethtool"
        "tcpstat"
        "bonding"
        "fibrechannel"
        "infiniband"
        "ipvs"
        "mdadm"
        "nfs"
        "nfsd"
        "tapestats"
        "dmmultipath"
        "bcache"
        "bcachefs"
        "zfs"
        "schedstat"
        "softnet"
      ];
      extraFlags = [
        "--collector.cpu.info"
      ];
    };

    # I don't have nvidia drivers
    # nvidia-gpu = {
    #   enable = true;
    #   listenAddress = promListenAddress;
    #   port = 9001;
    # };

    smartctl = {
      enable = true;
      listenAddress = promListenAddress;
      port = 9002;
    };
  };
}
