{
  config,
  lib,
  pkgs,
  ...
}:
let
  modulesLoad = pkgs.writeText "uhid.conf" "uhid\n";
  udevRule = pkgs.writeText "70-uhid.rules" ''
    KERNEL=="uhid", TAG+="uaccess"
  '';
in
{
  # The daemon needs unprivileged access to /dev/uhid.
  postInstall.uhid = {
    check = ''
      cmp -s ${modulesLoad} /etc/modules-load.d/uhid.conf &&
        cmp -s ${udevRule} /etc/udev/rules.d/70-uhid.rules
    '';
    message = ''
      sudo install -m644 ${modulesLoad} /etc/modules-load.d/uhid.conf
      sudo install -m644 ${udevRule} /etc/udev/rules.d/70-uhid.rules
      sudo modprobe uhid
      sudo udevadm control --reload-rules
      sudo udevadm trigger --name-match=uhid
    '';
  };

  systemd.user.services.cable-uhid-bridge = {
    Unit = {
      Description = "Virtual FIDO2 token forwarding passkey requests to a phone";
      Documentation = "https://github.com/baseman70/cable-uhid-bridge";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = lib.getExe (config.lib.nixGL.wrap pkgs.cable-uhid-bridge);
      Restart = "on-failure";
      RestartSec = "3s";
      Environment = "RUST_LOG=info";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
