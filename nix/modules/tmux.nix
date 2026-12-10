{
  pkgs,
  mod,
  sys,
  ...
}:
{
  home.file.".config/dotfiles" = mod.mkLink "shared";

  # tmux 3.8 runs each pane in a tmux-spawn-<uuid>.scope, and the default OOMPolicy=stop takes the whole pane down
  # when the kernel kills one process in it.
  xdg.configFile = sys.ifLinux {
    "systemd/user/tmux-spawn-.scope.d/oom.conf".text = ''
      [Scope]
      OOMPolicy=continue
    '';
  };

  programs = {
    tmux = {
      enable = true;
      prefix = "C-Space";
      mouse = true;
      terminal = "tmux-256color";
      keyMode = "vi";
      escapeTime = 0;
      extraConfig = ''
        set -ga terminal-overrides ",*:Tc"
        bind C-Space send-prefix
        set -g remain-on-exit failed
      '';
      plugins = with pkgs.tmuxPlugins; [
        resurrect
        {
          plugin = continuum;
          extraConfig = ''
            set -g @continuum-restore 'on'
          '';
        }
      ];
    };
  };
}
