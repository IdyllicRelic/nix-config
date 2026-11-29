{
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.luciole.nixosModules.default
    inputs.noctalia.nixosModules.default
  ];

  environment.systemPackages = with pkgs; [
    adw-gtk3
    alacritty
    sway-contrib.grimshot
    cliphist
    wl-clipboard
  ];

  programs = {
    luciole.enable = true;
    noctalia.enable = true;

    dconf.profiles.user.databases = [
      {
        lockAll = true;
        settings = {
          "org/gnome/desktop/interface" = {
            cursor-size = lib.gvariant.mkInt32 16;
            color-scheme = "prefer-dark";
            gtk-theme = "adw-gtk3";
            # font-name = "SUSE 11";
            # document-font-name = "SUSE 11";
            # monospace-font-name = "CaskaydiaCove Nerd Font 11";
          };
        };
      }
    ];
  };

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    hyprlock.enableGnomeKeyring = true;
  };

  services = {
    displayManager.noctalia-greeter.enable = true;
    gvfs.enable = true;
    gnome.gnome-keyring.enable = true;
    udev.extraRules = ''
      KERNEL=="card*", SUBSYSTEM=="drm", ATTRS{vendor}=="0x10de", ATTRS{device}=="0x25ed", SYMLINK+="dri/by-name/dgpu"
      KERNEL=="card*", SUBSYSTEM=="drm", ATTRS{vendor}=="0x8086", ATTRS{device}=="0x468b", SYMLINK+="dri/by-name/igpu"
    '';
    upower.enable = true;
  };

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}
