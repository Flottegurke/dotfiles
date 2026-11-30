{ lib, osConfig, ... }:
{
  programs.kitty = lib.mkIf osConfig.programs-config.kitty.enable {
    enable = true;

    themeFile = "Catppuccin-Mocha";

    font = {
      name = "Commic Ligatures";
      package = null;
    };

    settings = {
      enable_audio_bell = false;
      cursor_beam_thickness = 1.5;
      cursor_trail = 4;
      cusor_trail_decay = "0.08 0.081";
      cursor_trail_start_threshold = "150 3";
      scrollback_lines = 20000;
      wheel_scroll_multiplier = 6;
      touch_scroll_multiplier = 10;
      momentum_scroll = 0.95;
      scrollback_fill_enlarged_window = true;

      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      disable_ligatures = "never";
    };

    keybindings = {
      "ctrl+f" = "search_scrollback";
    };

    extraConfig = ''
      symbol_map U+e000-U+e00a,U+e0a0-U+e0a2,U+e0a3,U+e0b0-U+e0b3,U+e0b4-U+e0c8,U+e0ca,U+e0cc-U+e0d7,U+e200-U+e2a9,U+e300-U+e3e3,U+e5fa-U+e6b7,U+e700-U+e8ef,U+ea60-U+ec1e,U+ed00-U+efce,U+f000-U+f2ff,U+f300-U+f381,U+f400-U+f533,U+f0001-U+f1af0 Symbols Nerd Font Mono
    '';
  };
}
