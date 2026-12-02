{ pkgs, ... }:
{
  programs.mpv = {
    enable = true;
    config.volume = 10;
    scripts = [
      pkgs.mpvScripts.uosc
    ];
  };
}
