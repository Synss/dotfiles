{
  config,
  pkgs,
  sys,
  ...
}:
{
  programs.firefox = {
    enable = true;
    package = sys.ifLinux (config.lib.nixGL.wrap pkgs.firefox);
    profiles.default = { };
  };

  postInstall.firefox-nix = sys.apparmor.usernsStep {
    name = "firefox-nix";
    exe = "/nix/store/*-firefox-unwrapped-*/lib/firefox/firefox";
  };
}
