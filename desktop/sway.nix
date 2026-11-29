{ pkgs, ... }:
{
  environment.sessionVariables = {
    WLR_DRM_DEVICES = "/dev/dri/by-name/igpu";
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = [ ];
    package = pkgs.swayfx;
  };
}
