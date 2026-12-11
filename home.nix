{ lib, pkgs, ... }:

let
  # Bundle name inside lib/vst3 -> package. Names are listed by hand
  # because reading the package's folder at eval time would force a build
  # during evaluation (import from derivation).
  vst3Plugins = with pkgs; {
    "ZL Compressor" = zlcompressor;
    "ZL Equalizer 2" = zlequalizer;
    "ZL Spectrum Equalizer" = zlspectrumequalizer;
    "ZL Splitter" = zlsplitter;
  };
in
{
  home.username = "gagie";
  home.homeDirectory = "/home/gagie";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  targets.genericLinux.enable = true;

  # Already the default with genericLinux; kept explicit on purpose.
  targets.genericLinux.gpu.enable = true;

  home.packages =
    with pkgs;
    [
      bitwig-studio
      yabridge
      yabridgectl
    ]
    ++ lib.attrValues vst3Plugins;

  # One link per bundle, not the whole ~/.vst3, because yabridgectl
  # writes bridged Windows plugins into ~/.vst3/yabridge.
  home.file = lib.mapAttrs' (
    name: pkg:
    lib.nameValuePair ".vst3/${name}.vst3" { source = "${pkg}/lib/vst3/${name}.vst3"; }
  ) vst3Plugins;
}
