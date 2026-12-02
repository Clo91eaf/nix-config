{
  inputs,
  config,
  lib,
  ...
}:
let
  package = config.programs.luciole.package;
in
{
  imports = [
    inputs.luciole.homeModules.default
  ];

  programs.luciole.enable = true;

  # Browser portals choose their backend independently of the inode/directory
  # MIME association. Prefer Luciole's file chooser, then fall back to GNOME/GTK.
  xdg.configFile."xdg-desktop-portal/niri-portals.conf".text = ''
    [preferred]
    default=gnome;gtk;
    org.freedesktop.impl.portal.FileChooser=luciole;gnome;gtk;
    org.freedesktop.impl.portal.Access=gtk;
    org.freedesktop.impl.portal.Notification=gtk;
    org.freedesktop.impl.portal.Secret=gnome-keyring;
  '';

  # D-Bus services must be named after the name they provide. Luciole ships a
  # prefixed template to avoid collisions, so opt into the generic name here.
  xdg.dataFile."dbus-1/services/org.freedesktop.FileManager1.service".text = ''
    [D-BUS Service]
    Name=org.freedesktop.FileManager1
    Exec=${lib.getExe package} --file-manager-service
  '';
}
