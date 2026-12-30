{
  config,
  inputs,
  pkgs,
  ...
}:
let
  mellowThemes = inputs."fcitx5-mellow-themes";
  classicuiConf = "${config.home.homeDirectory}/nix-config/config/fcitx5/classicui.conf";
  phonoConf = "${config.home.homeDirectory}/nix-config/config/fcitx5/phono.conf";
  phonoModel = pkgs.callPackage ../../pkgs/phono-model.nix { };
  phonoDictionary = pkgs.callPackage ../../pkgs/phono-dictionary.nix { };
in
{
  imports = [
    ./rime-ice.nix
  ];

  xdg.dataFile = {
    "fcitx5/themes/mellow-youlan".source = "${mellowThemes}/mellow/mellow-youlan";
    "fcitx5/themes/mellow-youlan-dark".source = "${mellowThemes}/mellow/mellow-youlan-dark";
    "phono/models/phono-model-beta01-rvq96-3".source = phonoModel;
    "phono/dictionaries/phono-dict-base-v3-3".source = phonoDictionary;
  };

  xdg.configFile."fcitx5/conf/classicui.conf".source =
    config.lib.file.mkOutOfStoreSymlink classicuiConf;
  xdg.configFile."fcitx5/conf/phono.conf".source = config.lib.file.mkOutOfStoreSymlink phonoConf;
}
