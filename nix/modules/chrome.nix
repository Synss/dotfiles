{ pkgs, ... }:
{
  unfreePackages = [ "google-chrome" ];

  # Chrome's sandbox needs user namespaces, which Ubuntu only allows to
  # apps with an AppArmor profile. Ubuntu's profile only covers /usr/lib.
  #
  #   ```
  #   # /etc/apparmor.d/google-chrome-nix
  #   abi <abi/4.0>,
  #   include <tunables/global>
  #   profile google-chrome-nix /nix/store/*-google-chrome-*/bin/google-chrome* flags=(unconfined) {
  #     userns,
  #   }
  #   ```
  #   sudo apparmor_parser -r /etc/apparmor.d/google-chrome-nix
  home.packages = [ pkgs.google-chrome ];
}
