{ pkgs, sys, ... }:
{
  unfreePackages = [ "slack" ];

  home.packages = [ pkgs.slack ];

  postInstall.slack-nix = sys.apparmor.usernsStep {
    name = "slack-nix";
    exe = "/nix/store/*-slack-*/lib/slack/slack";
  };
}
