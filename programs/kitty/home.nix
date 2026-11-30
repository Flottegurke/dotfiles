{ lib, osConfig, ... }:
{
  programs.kitty = lib.mkIf osConfig.programs-config.kitty.enable {
    enable = true;

    font = {
      name = "Commic Ligatures";
      package = null;
    };

    settings = {
      scrollback_lines = 10000;
      enable_audio_bell = false;
      cursor_beam_thickness = 1.5;
      cursor_trail = 4;
      cusor_trail_decay = "0.08 0.081";
      cursor_trail_start_threshold = "150 2";

      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      disable_ligatures = "never";
    };
  };
}
