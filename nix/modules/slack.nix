{ pkgs, lib, ... }:
{
  nixpkgs.config.allowUnfreePredicate = pkg: lib.getName pkg == "slack";

  # Slack's sandbox needs user namespaces, which Ubuntu only allows to
  # apps with an AppArmor profile. Ubuntu's profile only covers /usr/lib.
  #
  #   ```
  #   # /etc/apparmor.d/slack-nix
  #   abi <abi/4.0>,
  #   include <tunables/global>
  #   profile slack-nix /nix/store/*-slack-*/lib/slack/slack flags=(unconfined) {
  #     userns,
  #   }
  #   ```
  #   sudo apparmor_parser -r /etc/apparmor.d/slack-nix
  home.packages = [ pkgs.slack ];
}
