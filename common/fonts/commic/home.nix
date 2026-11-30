{ config, lib, osConfig, ... }:
let
  variants = import ./variants.nix;
in
{
  config = lib.mkIf osConfig.roles-config.desktop-base.enable {
    fonts.fontconfig.enable = true;

    xdg.dataFile = lib.listToAttrs (
      map (variant: lib.nameValuePair "fonts/Commic/Commic-${variant}.ttf"
        {
          source = config.lib.file.mkOutOfStoreSymlink osConfig.age.secrets ."Commic-${variant}".path;
        }
      ) variants
    );
  };
}
