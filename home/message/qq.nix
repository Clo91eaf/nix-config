{
  inputs,
  ...
}:
{
  imports = [
    inputs.linuxqq-wayland-fix.homeModules.default
  ];

  programs.linuxqq-wayland-fix.enable = true;
}
