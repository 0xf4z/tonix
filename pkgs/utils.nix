{ pkgs, ... }:
{
 home.packages = with pkgs; [
	brightnessctl
	playerctl
	dust
	euro-office-desktopeditors
 ];
}
