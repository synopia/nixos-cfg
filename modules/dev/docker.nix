{
  inputs,
  pkgs,
  config,
  lib,
  self,
  ...
}:
with lib;
with self.lib;
let
  cfg = config.cfg.dev.docker;
in
{
  options.cfg.dev.docker = {
    enable = mkEnableOption "Docker";
  };

  config = mkIf cfg.enable {
    virtualisation.docker = {
      rootless = {
        enable = true;
        setSocketVariable = true;
        daemon.settings = {
          "default-address-pools" = [
            {
              base = "172.16.0.0/12";
              size = 24;
            }
          ];
        };
      };

      # Periodically remove unused layers while retaining recent build cache.
      autoPrune = {
        enable = true;
        dates = "weekly";
        flags = [ "--filter=until=168h" ];
      };
    };
  };
}
