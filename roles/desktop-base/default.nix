{ lib, config, pkgs, ... }:
lib.mkIf config.roles-config.desktop-base.enable {
  environment.systemPackages = with pkgs; [
    signal-desktop
    gum
    glow
    tokei
    rpi-imager
    wireguard-tools
    nerd-fonts.symbols-only
    nvtopPackages.full
  ];
  programs.thunderbird.enable = true;
  programs-config.brave.enable = true;

  programs-config.kitty.enable = true;
  programs-config.zoxide.enable = true;
  programs-config.yazi.enable = true;
  programs-config.eza.enable = true;
  programs-config.bat.enable = true;
  programs-config.starship.enable = true;

  services = {
    fwupd.enable = true; # BIOS update daemon
    printing.enable = true;
    pipewire.enable = true;
    xserver.enable = true;
    libinput.enable = true;
  };

  networking.wireguard.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General.ControllerMode = "dual";
    settings.General.Name = config.networking.hostName;
  };

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

}
