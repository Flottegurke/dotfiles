{ config, lib, ... }:
let
  variants = import ./variants.nix;
in
{
  age.secrets = lib.mkIf (config.users-config.flottegurke.enable && config.roles-config.desktop-base.enable) (
    lib.genAttrs (map (variant: "Commic-${variant}") variants)
      (name: {
        file = ../../../secrets + "/${name}.age";

        owner = "flottegurke";
        group = "users";
        mode = "0400";
      })
  );
}
