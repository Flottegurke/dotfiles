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
      cursor_trail_decay = "0.2 0.35";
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
      modify_font = "baseline -2px";

      tab_bar_style = "separator";
      tab_separator = "\" │ \"";
      tab_bar_edge = "top";
      tab_bar_align = "center";
      tab_bar_margin_width = 4;
      tab_bar_margin_height = "6 6";
      tab_bar_show_new_tab_button = false;
      tab_bar_min_tabs = 2;
      active_tab_background = "#585b70";
      active_tab_foreground = "#cdd6f4";
      active_tab_font_style = "bold";
      inactive_tab_background = "#313244";
      inactive_tab_foreground = "#bac2de";
      inactive_tab_font_style = "normal";
      tab_bar_background = "#181825";
      tab_bar_margin_color = "#1e1e2e";
      tab_title_template = "{fmt.fg._f38ba8}{bell_symbol}{fmt.fg._a6e3a1}{activity_symbol}{fmt.fg.tab}{index} {title.strip()}";
      tab_activity_symbol = " ";
      bell_on_tab = " ";
      tab_switch_strategy = "previous";

      enabled_layouts = "splits,stack,tall,grid";
      window_border_width = "2pt";
      active_border_color = "#585b70";
      bell_border_color = "#f9e2af";
      inactive_border_color = "#313244";
      inactive_text_alpha = -0.70;
    };

    keybindings = {
      "ctrl+f" = "search_scrollback";

      "ctrl+t" = "new_tab";
      "ctrl+w" = "close_tab";
      "ctrl+tab" = "next_tab";
      "ctrl+shift+tab" = "previous_tab";

      "alt+p" = "launch --location=split --cwd=current";
      "alt+o" = "close_window";
      "alt+s" = "toggle_layout stack";
      "alt+t" = "layout_action rotate";
      "alt+h" = "neighboring_window left";
      "alt+l" = "neighboring_window right";
      "alt+k" = "neighboring_window up";
      "alt+j" = "neighboring_window down";
      "alt+shift+h" = "move_window left";
      "alt+shift+l" = "move_window right";
      "alt+shift+k" = "move_window up";
      "alt+shift+j" = "move_window down";
      "alt+ctrl+h" = "resize_window narrower 20";
      "alt+ctrl+l" = "resize_window wider 20";
      "alt+ctrl+j" = "resize_window taller 10";
      "alt+ctrl+k" = "resize_window shorter 10";
      "alt+1" = "goto_layout splits";
      "alt+2" = "goto_layout tall";
      "alt+3" = "goto_layout grid";
    };

    extraConfig = ''
      # Delegate copying to Zsh when a keyboard selection exists
      map ctrl+shift+c copy_selection_or_last_command_output
      map --when-focus-on var:zsh_selection=1 ctrl+shift+c send_text all \e[99;6u 

      symbol_map U+e000-U+e00a,U+e0a0-U+e0a2,U+e0a3,U+e0b0-U+e0b3,U+e0b4-U+e0c8,U+e0ca,U+e0cc-U+e0d7,U+e200-U+e2a9,U+e300-U+e3e3,U+e5fa-U+e6b7,U+e700-U+e8ef,U+ea60-U+ec1e,U+ed00-U+efce,U+f000-U+f2ff,U+f300-U+f381,U+f400-U+f533,U+f0001-U+f1af0 Symbols Nerd Font Mono
    '';
  };
}
