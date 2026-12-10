{ pkgs, ... }:

{
  # TODO: confirm Gage's Linux username (run `whoami` on his PC).
  home.username = "gage";
  home.homeDirectory = "/home/gage";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  targets.genericLinux.enable = true;

  # Already the default with genericLinux; kept explicit on purpose.
  targets.genericLinux.gpu.enable = true;

  home.packages = with pkgs; [
    bitwig-studio
    yabridge
    yabridgectl
  ];
}
