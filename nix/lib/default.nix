{ pkgs }:
(import ./platform.nix { inherit pkgs; })
// {
  apparmor = import ./apparmor.nix { inherit pkgs; };
  langPkg = import ./lang.nix { inherit (pkgs) lib; };
  modules = import ./modules.nix { };
}
