
{ config, lib, osConfig, ... }:
{
  programs.starship = lib.mkIf osConfig.programs-config.starship.enable {
    enable = true;

    enableZshIntegration = config.programs.zsh.enable;
    enableBashIntegration = config.programs.bash.enable;

    settings = {
      add_newline = true;

      format = "$username$hostname$directory$git_branch$git_status$nix_shell$status$character";
      right_format = "$cmd_duration";

      palette = "catppuccin_mocha";

      palettes.catppuccin_mocha = {
        rosewater = "#f5e0dc";
        flamingo = "#f2cdcd";
        pink = "#f5c2e7";
        mauve = "#cba6f7";
        red = "#f38ba8";
        maroon = "#eba0ac";
        peach = "#fab387";
        yellow = "#f9e2af";
        green = "#a6e3a1";
        teal = "#94e2d5";
        sky = "#89dceb";
        sapphire = "#74c7ec";
        blue = "#89b4fa";
        lavender = "#b4befe";
        text = "#cdd6f4";
        subtext1 = "#bac2de";
        subtext0 = "#a6adc8";
        overlay2 = "#9399b2";
        overlay1 = "#7f849c";
        overlay0 = "#6c7086";
        surface2 = "#585b70";
        surface1 = "#45475a";
        surface0 = "#313244";
        base = "#1e1e2e";
        mantle = "#181825";
        crust = "#11111b";
      };

      username = {
        show_always = false;
        style_user = "bold sapphire";
        style_root = "bold red";
        format = "[$user]($style) ";
      };

      hostname = {
        ssh_only = true;
        ssh_symbol = "ssh ";
        style = "bold peach";
        format = "[$ssh_symbol$hostname]($style) ";
      };

      directory = {
        truncation_length = 4;
        truncation_symbol = "…/";
        style = "bold sapphire";
        format = "[$path]($style)[$read_only]($read_only_style) ";
      };

      git_branch = {
        symbol = " ";
        style = "bold mauve";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold yellow";
        format = "([$all_status$ahead_behind]($style) )";
      };

      nix_shell = {
        disabled = false;
        symbol = "❄ ";
        style = "bold blue";
        format = "[$symbol$state( $name)]($style) ";
      };

      cmd_duration = {
        min_time = 2000;
        style = "overlay1";
        format = "[took $duration]($style) ";
      };

      status = {
        disabled = false;
        symbol = "✘ ";
        style = "bold red";
        format = "[$symbol$status]($style) ";
      };

      character = {
        success_symbol = "[❯](bold sapphire)";
        error_symbol = "[❯](bold red)";
      };
    };
  };
}

