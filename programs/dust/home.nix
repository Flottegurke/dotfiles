{ pkgs, ... }:
{
  home.packages = [ pkgs.dust ];

  xdg.configFile."dust/config.toml".source =
    (pkgs.formats.toml { }).generate "dust-config" {
      reverse = true;
      limit-filesystem = true;
      dim = false;
      ignore-hidden = false;
      display-full-paths = false;
      display-apparent-size = false;
      no-colors = false;
      no-bars = false;
      disable-progress = false;
      skip-total = false;
      collapse = [
        ".git"
        "node_modules"
        "target"
        ".venv"
      ];
    };
}
