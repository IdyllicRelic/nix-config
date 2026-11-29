{ inputs, pkgs, ... }:
{
  imports = [ inputs.helium-flake.nixosModules.default ];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    steelix
    nixd
    nixfmt
    podman-compose
  ];

  # Podman
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  programs = {
    helium.enable = true;
    git.enable = true;
  };

  # Services
  services = {
    ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp;
      rulesProvider = pkgs.ananicy-rules-cachyos;
    };
    flatpak.enable = true;
    fwupd.enable = false;
    scx-loader = {
      enable = true;
      config.default_sched = "scx_lavd";
    };
    power-profiles-daemon.enable = true;
    undervolt = {
      enable = true;
      coreOffset = -100;
      gpuOffset = -100;
    };
  };

  hardware.bluetooth.enable = true;
}
