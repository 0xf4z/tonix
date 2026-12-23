{ inputs, config, pkgs, ... }:

{
  imports = [
	./modules/firefox.nix
	./modules/kitty.nix
	./modules/git.nix
	./modules/bash.nix
	./modules/fastfetch.nix
	./pkgs/utils.nix
	./pkgs/wall.nix
	./home-modules/niri.nix
	./home-modules/waypaper.nix
	./home-modules/gtk.nix
	./home-modules/qt.nix
  ];
  home.username = "zenith";
  home.homeDirectory = "/home/zenith";
  home.stateVersion = "26.11";

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  home.packages = with pkgs; [
    btop
    kitty
    unzip
    rustdesk-flutter
    nautilus
    plezy
    vscodium
    fuzzel
  ];
}
