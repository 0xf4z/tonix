{ pkgs, ... }:
{
 home.packages = with pkgs; [
	brightnessctl
	playerctl
	dust
	euro-office-desktopeditors
	xwayland-satellite
	thunderbird-latest-bin
 ];
}
