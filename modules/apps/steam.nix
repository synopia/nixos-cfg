{
  pkgs,
  config,
  self,
  lib,
  inputs,
  ...
}:
with lib;
with self.lib;
let
  cfg = config.cfg.apps.steam;
in
{
  options.cfg.apps.steam = {
    enable = mkEnableOption "Steam";
  };
  imports = [
    {
      nixpkgs.overlays = [
        inputs.proton-ge.overlays.default
      ];
    }
  ];
  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [ mediainfo mkvtoolnix mangohud ];
    programs.gpu-screen-recorder = enabled;
    programs.steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge ];
    };
    programs.gamescope = enabled;
  };
}
