{ pkgs, ... }:
{
  home.packages = with pkgs; [
    obsidian
  ];

  programs.obsidian = {
    enable = true;

    vaults.notes.target = "Documents/Obsidian";

    defaultSettings.app = {
      alwaysUpdateLinks = true;
      spellcheck = true;
    };
  };
}
