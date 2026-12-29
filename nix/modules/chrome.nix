{ pkgs, sys, ... }:
{
  unfreePackages = [ "google-chrome" ];

  home.packages = [ pkgs.google-chrome ];

  postInstall.google-chrome-nix = sys.apparmor.usernsStep {
    name = "google-chrome-nix";
    exe = "/nix/store/*-google-chrome-*/bin/google-chrome*";
  };
}
