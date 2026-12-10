{ pkgs, sys, ... }:
let
  # The Bazel server forks from the first client and stays in its cgroup, so starting the client in its own
  # scope keeps the server and its actions out of the tmux pane that systemd-oomd would otherwise kill.
  bazelInScope = pkgs.writeShellScript "bazel" ''
    if [ -S "''${XDG_RUNTIME_DIR:-/nonexistent}/bus" ] && command -v systemd-run >/dev/null; then
      exec systemd-run --user --scope --quiet --collect -p OOMPolicy=continue \
        --description="bazel $1" -- ${pkgs.bazelisk}/bin/bazelisk "$@"
    fi
    exec ${pkgs.bazelisk}/bin/bazelisk "$@"
  '';
in
{
  home.packages = [
    pkgs.bazelisk
    pkgs.perfetto # Profile analysis
    pkgs.lcov # Coverage report
  ];

  home.file = sys.ifLinux {
    ".local/bin/bazel".source = bazelInScope;
  };
}
