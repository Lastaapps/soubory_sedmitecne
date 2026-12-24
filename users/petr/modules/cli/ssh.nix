{ ... }:

{
  # ssh -o PubkeyAuthentication=no -o PreferredAuthentications=password

  services.ssh-agent = {
    enable = true;
    defaultMaximumIdentityLifetime = 6 * 3600;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        # Previous Home Assistant defaults
        forwardAgent = false;
        addKeysToAgent = "yes";
        compression = true;
        identityAgent = "~/.bitwarden-ssh-agent.sock";
      };
      "pi4" = {
        hostname = "lastope2.sh.cvut.cz";
        user = "admin";
        identityFile = "/home/petr/.ssh/pi4.pub";
        port = 56943;
      };
      "pi4-wg" = {
        hostname = "10.42.69.12";
        user = "admin";
        identityFile = "/home/petr/.ssh/pi4.pub";
        port = 56943;
      };
      "asus" = {
        hostname = "192.168.1.1";
        user = "root";
        identityFile = "/home/petr/.ssh/asus_router.pub";
      };
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "/home/petr/.ssh/github.pub";
      };
      "gitlab.fit.cvut.cz" = {
        hostname = "gitlab.fit.cvut.cz";
        user = "lastope2";
        identityFile = "/home/petr/.ssh/gitlab_fit.pub";
      };
      "git.sh.cvut.cz" = {
        hostname = "git.sh.cvut.cz";
        user = "lastope2";
        identityFile = "/home/petr/.ssh/gitlab_sh.pub";
      };
    };
  };
}
