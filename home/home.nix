{ config, pkgs, lib, ... }:

{
  programs.zsh = {
    enable = true;
    shellAliases = {};
    initContent = ''
      
    '';
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Nick Fish";
      user.email = "thenickfish@protonmail.com";
      push.autoSetupRemote = true;
    };
  };

  programs.starship.enable = true;

  home.stateVersion = "24.11";
}