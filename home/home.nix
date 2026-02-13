{ config, pkgs, lib, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    shellAliases = {};
    initContent = ''
      
    '';
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "spaceship";
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Nick Fish";
      user.email = "73652100+shnmfish@users.noreply.github.com";
      push.autoSetupRemote = true;
    };
  };

  programs.starship.enable = true;

  home.stateVersion = "24.11";
}