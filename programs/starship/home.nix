{ config, lib, osConfig, ... }:
{
  programs.starship = lib.mkIf osConfig.programs-config.starship.enable {
    enable = true;

    enableZshIntegration = config.programs.zsh.enable;
    enableBashIntegration = config.programs.bash.enable;

    settings = {
      add_newline = true;

      format = "$username$hostname$directory$git_branch$status$character";
      right_format = "$cmd_duration$jobs$shlvl$sudo$git_status$nix_shell$java$python$nodejs$rust$cmake";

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
        ssh_symbol = " ";
        trim_at = "";

        style = "bold peach";
        format = "[$ssh_symbol$hostname]($style) ";
      };

      directory = {
        truncation_length = 3;
        truncation_symbol = "…/";
        truncate_to_repo = true;
        fish_style_pwd_dir_length = 3;
        read_only = "  ";
        read_only_style = "bold red";

        style = "bold sapphire";
        repo_root_style = "bold underline sapphire";
        before_repo_root_style = "overlay1";
        format = "[$path]($style)[$read_only]($read_only_style) ";
        repo_root_format = "[$before_root_path]($before_repo_root_style)[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
      };

      git_branch = {
        symbol = " ";
        truncation_length = 20;
        truncation_symbol = "…";

        style = "bold mauve";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        conflicted = "[󰅚 $count](bold red) ";
        ahead = "[ $count](bold sapphire) ";
        behind = "[ $count](bold peach) ";
        diverged = "[ $ahead_count](bold sapphire) [ $behind_count](bold peach) ";
        untracked = "[ $count](bold peach) ";
        stashed = "[ $count](mauve) ";
        modified = "[ $count](yellow) ";
        staged = "[ $count](green) ";
        renamed = "[󱀱 $count](blue) ";
        deleted = "[󰮉 $count](red) ";

        style = "bold yellow";
        format = "([$all_status$ahead_behind]($style))";
      };

      nix_shell = {
        disabled = false;
        heuristic = false;

        impure_msg = "[󱄅 (\\($name\\))](bold yellow)";
        pure_msg = "[󱄅 (\\($name\\))](bold green)";
        unknown_msg = "[󱄅 (\\($name\\))](bold blue)";

        format = "$state ";
      };

      cmd_duration = {
        min_time = 2000;

        style = "overlay1";
        format = "[ $duration]($style) ";
      };

      status = {
        disabled = false;
        symbol = "󰅚 ";
        not_executable_symbol = "󰜺 ";
        not_found_symbol = " ";
        sigint_symbol = "󰙧 ";
        signal_symbol = "󰗖 ";
        recognize_signal_code = true;
        map_symbol = true;

        style = "bold red";
        format = "[$symbol$status( $common_meaning)( $signal_name)]($style) ";
      };

      character = {
        success_symbol = "[❯](bold sapphire)";
        error_symbol = "[❯](bold red)";

        vimcmd_symbol = "[❮](bold green)";
        vimcmd_replace_one_symbol = "[❮](bold mauve)";
        vimcmd_replace_symbol = "[❮](bold red)";
        vimcmd_visual_symbol = "[❮](bold blue)";
      };
      jobs = {
        disabled = false;
        symbol = " ";
        symbol_threshold = 1;
        number_threshold = 1;

        style = "bold teal";
        format = "[$symbol$number]($style) ";
      };
      shlvl = {
        disabled = false;

        threshold = 2;
        symbol = " ";
        style = "overlay1";

        format = "[$symbol$shlvl]($style) ";
      };
      sudo = {
        disabled = false;
        symbol = "󰍀 ";

        style = "bold peach";
        format = "[$symbol]($style) ";
      };
      python = {
        symbol = " ";
        style = "yellow";

        format = "[$symbol$version( \\($virtualenv\\))]($style) ";
      };
      java = {
        symbol = " ";
        style = "peach";

        format = "[$symbol$version]($style) ";
      };
      nodejs = {
        symbol = " ";
        style = "green";

        format = "[$symbol$version]($style) ";
      };
      rust = {
        symbol = " ";
        style = "peach";

        format = "[$symbol$version]($style) ";
      };
      cmake = {
        symbol = " ";
        style = "blue";

        format = "[$symbol$version]($style) ";
      };
    };
  };
}
