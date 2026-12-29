{ config, lib, ... }:
let
  step = name: s: ''
    if ! {
      ${s.check}
    } >/dev/null 2>&1; then
      warnEcho ${lib.escapeShellArg "${name}: manual step needed"}
      ${lib.concatMapStringsSep "\n" (line: "warnEcho ${lib.escapeShellArg "  ${line}"}") (
        lib.splitString "\n" (lib.removeSuffix "\n" s.message)
      )}
    fi
  '';
in
{
  options.postInstall = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule {
        options = {
          check = lib.mkOption {
            type = lib.types.str;
            description = "Shell command that succeeds once the step is done.";
          };
          message = lib.mkOption {
            type = lib.types.lines;
            description = "Instructions printed on activation while `check` fails.";
          };
        };
      }
    );
    default = { };
    description = "Manual steps outside Home Manager's reach, printed on activation until done.";
  };

  config.home.activation.postInstall = lib.mkIf (config.postInstall != { }) (
    lib.hm.dag.entryAfter [ "writeBoundary" ] (
      lib.concatStrings (lib.mapAttrsToList step config.postInstall)
    )
  );
}
