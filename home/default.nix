{ ... }:
{
  imports = [
    ./sway.nix
    # ./hyprland.nix
  ];

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  home = {
    username = "seyrn";
    homeDirectory = "/home/seyrn";
    stateVersion = "24.11";
  };
}
