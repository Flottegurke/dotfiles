{ lib, ... }:
{
  options.programs-config.starship.enable = lib.mkEnableOption "Starship shell prompt";
}
