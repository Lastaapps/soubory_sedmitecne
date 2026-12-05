{ pkgs, ... }:

{
  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
  };

  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
  };

  home.packages = with pkgs; [
  ];
}
