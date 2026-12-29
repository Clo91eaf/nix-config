{ ... }:
{
  programs = {
    ssh.enableAskPassword = false;
    mtr.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    # niri
    niri.enable = true;
  };
}
