{ pkgs, pkgs-unstable, ... }:

{
  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
    package = pkgs-unstable.antigravity-cli;
  };

  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
  };

  home.packages = with pkgs; [
  ];
}
