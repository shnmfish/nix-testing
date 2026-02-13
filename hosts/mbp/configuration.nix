{ pkgs, ... }:

{
  system.primaryUser = "nmfish";

  # CLI tools (replaces brew install)
  environment.systemPackages = with pkgs; [
    vscode lens drawio obsidian
  ];

  # GUI apps (declarative Homebrew)
  homebrew = {
    enable = true;
    # onActivation.cleanup = "zap";
    casks = [ "iterm2" ];
  };

  # macOS preferences
  system.defaults = {
    dock.autohide = false;
    finder.AppleShowAllFiles = true;
    # NSGlobalDomain.KeyRepeat = 2;
  };

  # Determinate installer manages Nix itself
  nix.enable = false;

  system.stateVersion = 5;
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;
         
}