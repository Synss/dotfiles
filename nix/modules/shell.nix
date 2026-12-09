{
  pkgs,
  lib,
  sys,
  dotfilesDir,
  ...
}:
{
  home.sessionVariables.SHELL = "${pkgs.zsh}/bin/zsh";

  home.packages =
    with pkgs;
    [
      fd
      glow
      ripgrep
      ruby
      vivid
      zsh
    ]
    ++ sys.onLinux xclip;

  programs = {
    zsh = {
      enable = true;
      autosuggestion.enable = true;
      fastSyntaxHighlighting.enable = true;
      # path_helper in /etc/zprofile moves inherited Nix paths behind /usr/bin.
      profileExtra = ''
        for p in ''${=NIX_PROFILES}; do path=("$p/bin" $path); done
        unset p
        typeset -U path
      '';
      initContent =
        with lib;
        mkMerge [
          (mkBefore ''
            DOTFILES_ZSH="${dotfilesDir}/zsh"
          '')
          (mkOrder 550 ''
            fpath+=(${dotfilesDir}/zsh/completions)
          '')
          ''
            for f in ${dotfilesDir}/zsh/conf.d/*.zsh; do source "$f"; done
            () { for f; do source "$f"; done } ${dotfilesDir}/zsh/conf.d/*.local(N)
          ''
        ];
    };

    bat = {
      enable = true;
      config.style = "header-filename,header-filesize,rule";
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
      config.global.log_format = "-";
    };

    eza = {
      enable = true;
      enableZshIntegration = true;
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
      defaultCommand = "fd --hidden --exclude .venv";
    };

    nix-index = {
      enable = true;
      enableZshIntegration = true;
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
      options = [
        "--cmd"
        "cd"
      ];
    };
  };
}
