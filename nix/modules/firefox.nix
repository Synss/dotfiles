{
  config,
  pkgs,
  sys,
  ...
}:
{
  # Firefox's sandbox needs user namespaces, which Ubuntu only allows to
  # apps with an AppArmor profile. Ubuntu's profile only covers /usr/lib.
  #
  #   ```
  #   # /etc/apparmor.d/firefox-nix
  #   abi <abi/4.0>,
  #   include <tunables/global>
  #   profile firefox-nix /nix/store/*-firefox-unwrapped-*/lib/firefox/firefox flags=(unconfined) {
  #     userns,
  #   }
  #   ```
  #   sudo apparmor_parser -r /etc/apparmor.d/firefox-nix
  programs.firefox = {
    enable = true;
    package = sys.ifLinux (config.lib.nixGL.wrap pkgs.firefox);
    profiles.default = { };
  };
}
