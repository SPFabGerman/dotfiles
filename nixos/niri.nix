{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  makeService = description: exec: {
    description = description;
    after = [ "graphical-session.target" ];
    requisite = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    enableDefaultPath = false;
    serviceConfig = {
      Type = "simple";
      ExecStart = exec;
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
in
{
  programs.niri.enable = true;
  security.polkit.enable = true; # polkit
  services.gnome.gnome-keyring.enable = true; # secret service
  security.pam.services.swaylock = { }; # Allows swaylock to confirm a password.

  environment.systemPackages = with pkgs; [
    waybar
    wlr-which-key
    # mako
    swaybg
    swaylock
    swayidle
    swaynotificationcenter
    xwayland-satellite
    brightnessctl
    wl-mirror
    polkit_gnome
    udiskie # Automount utility
    playerctl # Media control
    libnotify # for notify-send command
    batsignal
    nwg-drawer # Application Launcher
    nwg-bar # Power Menu
  ];

  # These are user-services and not system-services. Thus they have to be enabled manually.
  systemd.user.services.polkit-gnome-authentication-agent-1 = makeService "The GNOME authentication agent" "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
  systemd.user.services.swayidle = makeService "Sway Idle daemon" "${lib.getExe pkgs.swayidle} -w";
  systemd.user.services.udiskie = makeService "Automounter for removable media" "${lib.getExe' pkgs.udiskie "udiskie"}";
  # BUG: Batsignal starts an arbitrary notification daemon if one isn't available yet.
  # This is a race condition and can prevent swaync from starting, thus we add a little sleep.
  systemd.user.services.batsignal = makeService "Lightweight battery daemon" "${lib.getExe pkgs.bash} -c 'sleep 5; exec ${lib.getExe pkgs.batsignal}'";
}
