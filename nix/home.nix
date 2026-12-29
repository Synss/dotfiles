{
  config,
  lib,
  stateVersion,
  username,
  homeDirectory,
  dotfilesDir,
  ...
}:
{
  imports = [ ./modules/post-install.nix ];

  options.unfreePackages = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "Names of unfree packages to allow, as `lib.getName` returns them.";
  };

  config = {
    _module.args.mod = import ./modules/lib {
      inherit
        config
        dotfilesDir
        ;
    };
    home = {
      inherit stateVersion username homeDirectory;
    };
    xdg.configFile."nix/nix.conf".text = "accept-flake-config = true\n";
    nixpkgs.config.allowUnfreePredicate = pkg: lib.elem (lib.getName pkg) config.unfreePackages;
  };
}
