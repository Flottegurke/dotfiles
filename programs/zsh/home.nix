{ config, lib, inputs, pkgs, ... }:
{
  xdg.configFile."fsh/catppuccin-mocha.ini" = lib.mkIf config.programs.zsh.enable {
    source = ./themes/catppuccin-mocha.ini;
  };

  programs.zsh = lib.mkIf config.programs.zsh.enable {
    enableCompletion = true;
    syntaxHighlighting.enable = false;
    defaultKeymap = "emacs";

    shellAliases = {
      rg = "rg --smart-case --hyperlink-format=kitty";
      diff = "diff --color=auto";
      grep = "grep --color=auto";
      df = "df -hT";
      du = "du -h";
      free = "free -h";
      l = "lazygit";
    };

    setOptions = [
      "AUTO_PUSHD" # Remember previously visited directorys
      "PUSHD_IGNORE_DUPS"
    ];

    localVariables = {
      DIRSTACKSIZE = 20;
      WORDCHARS = "";
    };

    history = {
      size = 50000;
      save = 50000;

      extended = true;
    };

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
      highlight = "fg=#7f849c"; # Catppuccin mocha Overlay 1
    };

    initContent = lib.mkMerge [
      (lib.mkIf config.programs.fzf.enable (
        lib.mkOrder 580 ''
          # fzf history search
          export FZF_CTRL_R_OPTS="--height=20% --min-height=7"
          export FZF_CTRL_T_OPTS="--height=30% --min-height=10 --walker-skip .git,node_modules,.direnv,result \
            --preview 'if [ -d {} ]; then ${pkgs.eza}/bin/eza -la --group-directories-first --color=always -- {}; \
            elif [ -f {} ]; then ${pkgs.bat}/bin/bat --color=always --paging=never --style=numbers --line-range=:200 -- {}; fi' \
            --preview-window='right,50%,wrap' --bind='ctrl-/:toggle-preview'"
          export FZF_ALT_C_OPTS="--height=40% --min-height=12 --walker-skip .git,node_modules,.direnv,result
            --preview '${pkgs.eza}/bin/eza -la --group-directories-first --color=always -- {}'
            --preview-window='right,50%,wrap' --bind='ctrl-/:toggle-preview'"
          source ${config.programs.fzf.package}/share/fzf/key-bindings.zsh
        bindkey -M emacs -r '^T' # Remove the original fzf binding
        bindkey -M emacs '^[f' fzf-file-widget # Alt+F: fzf file selection
        ''
      ))

      (lib.mkOrder 600 ''
        # fzf-tab
        zstyle ':completion:*:descriptions' format '[%d]'
        zstyle ':completion:*' menu no
        zstyle ':completion:*:git-checkout:*' sort false
        zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
        zstyle ':fzf-tab:*' show-group full
        zstyle ':fzf-tab:*' fzf-min-height 10
        zstyle ':fzf-tab:*' fzf-bindings 'tab:transform:if [ "$FZF_MATCH_COUNT" -eq 1 ]; then echo accept; else echo down; fi' # Accept with Tab if only one result remains otherwise move to the next result


        # File and directory previews
        zstyle ':fzf-tab:complete:*:*' fzf-preview '
          if [[ -n "$realpath" && -d "$realpath" ]]; then
            ${pkgs.eza}/bin/eza -la --icons=always --group-directories-first --color=always -- "$realpath"
          elif [[ -n "$realpath" && -f "$realpath" ]]; then
            ${pkgs.bat}/bin/bat --color=always --style=numbers --line-range=:200 -- "$realpath"
          fi
        '
        zstyle ':fzf-tab:complete:*:options' fzf-preview # No file preview for command options

        zstyle ':fzf-tab:*' use-fzf-default-opts yes
        zstyle ':fzf-tab:*' fzf-flags \
          '--color=fg:#cdd6f4,fg+:#cdd6f4,bg:#1e1e2e,bg+:#313244,hl:#74c7ec,hl+:#74c7ec,prompt:#74c7ec,pointer:#74c7ec,marker:#a6e3a1,info:#a6adc8,header:#a6adc8' \
          '--preview-window=right:50%:wrap'

        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      '')

      (lib.mkOrder 1200 ''
        _kitty_clone_split() {
          zle -I
          kitten @ --to "$KITTY_LISTEN_ON" launch --location=split --cwd "$PWD" --copy-env > /dev/null
          zle reset-prompt
        }

        zle -N _kitty_clone_split

        bindkey -M emacs '^[p' _kitty_clone_split
      '')

      (lib.mkOrder 2000 ''
        # Autosuggestions
        ZSH_AUTOSUGGEST_ACCEPT_WIDGETS=()
        ZSH_AUTOSUGGEST_PARTIAL_ACCEPT_WIDGETS=()
        bindkey '^@' autosuggest-accept


        # Whole word keybindings
        bindkey -M emacs '^[[1;5D' backward-word
        bindkey -M emacs '^[[1;5C' forward-word
        bindkey -M emacs '^H' backward-kill-word
        bindkey -M emacs '^[[3;5~' kill-word

        # Shift Select
        source ${inputs.zsh-shift-select}/zsh-shift-select.plugin.zsh
        zle_highlight+=(region:bg=#585b70,fg=#cdd6f4)

        # Synchronize Zsh selection state with Kitty
        function kitty-selection-update() {
          [[ -n "$KITTY_WINDOW_ID" ]] || return 0
          if (( REGION_ACTIVE && CURSOR != MARK )); then
            printf '\033]1337;SetUserVar=zsh_selection=MQ==\007' > /dev/tty
          else
            printf '\033]1337;SetUserVar=zsh_selection\007' > /dev/tty
          fi
        }

        # Clear selection state when leaving the command-line editor
        function kitty-selection-reset() {
          [[ -n "$KITTY_WINDOW_ID" ]] || return 0
          printf '\033]1337;SetUserVar=zsh_selection\007' > /dev/tty
        }

        # Copy the selected command-line text
        function kitty-copy-region() {
          if (( REGION_ACTIVE && CURSOR != MARK )); then
            local -i start=$(( CURSOR < MARK ? CURSOR : MARK ))
            local -i end=$(( CURSOR > MARK ? CURSOR : MARK ))

            print -rn -- "''${BUFFER[start+1,end]}" |
              ${pkgs.wl-clipboard}/bin/wl-copy
          fi
        }

        zle -N kitty-copy-region

        bindkey -M shift-select '^[[99;6u' kitty-copy-region

        autoload -Uz add-zle-hook-widget
        add-zle-hook-widget line-pre-redraw kitty-selection-update
        add-zle-hook-widget line-finish kitty-selection-reset


        # Fast Syntax Highlighting
        export FAST_WORK_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/fsh"
        mkdir -p "$FAST_WORK_DIR"

        source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

        fast-theme -q XDG:catppuccin-mocha
      '')
      (lib.mkIf config.programs.zoxide.enable (
        lib.mkOrder 2100 ''
          eval "$(${lib.getExe config.programs.zoxide.package} init zsh)"
        ''
      ))
      (lib.mkOrder 2200 ''
        # Mark modern Nix shells for Starship
        nix() {
          if [[ "$1" == "shell" ]]; then
            shift
            local -a packages
            local arg

            for arg in "$@"; do
              [[ "$arg" == -* ]] && break
              packages+=("''${arg##*#}")
            done

            IN_NIX_SHELL=impure name="''${(j:, :)packages}" command nix shell "$@"
          else
            command nix "$@"
          fi
        }
      '')
    ];
  };
}
