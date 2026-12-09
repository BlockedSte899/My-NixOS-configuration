{ pkgs-unstable, ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Enable cloudflare warp
  services.cloudflare-warp = {
    enable = true;
    package = pkgs-unstable.cloudflare-warp;
  };

  # ZerotierOne
  services.zerotierone = {
    enable = true;
    port = 9993;
    joinNetworks = [ "8850338390106a82" ];
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;
}
