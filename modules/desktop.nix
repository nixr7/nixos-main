{ pkgs, ... }:

{
  services.xserver.enable = true;

  # COSMIC
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;

  {
    services.system76-scheduler.enable = true;
  };

  programs.dconf.enable = true;

  services.xserver.xkb = {
    layout = "us,ara";
    options = "grp:alt_shift_toggle";
  };

  # PipeWire
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    audio.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    ibm-plex
    noto-fonts
    noto-fonts-color-emoji
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
