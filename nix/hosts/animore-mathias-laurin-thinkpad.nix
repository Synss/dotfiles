{ sys, ... }: {
  imports = [
    ../profiles/alacritty.nix
    ../profiles/base.nix
  ]
  ++ sys.modules.imports {
    dir = ../modules;
    modules = [
      "bazel"
      "cable-uhid-bridge"
      "claude"
      "chrome"
      "containers"
      "firefox"
      "gcloud"
      "mousepad"
      "slack"
      "sshpass"
    ];
  };

  languages = {
    ansible.enable = true;
    bash.enable = true;
    cc.enable = true;
    github-actions.enable = true;
    javascript.enable = true;
    json.enable = true;
    lua.enable = true;
    nix.enable = true;
    perl.enable = true;
    python.enable = true;
    ruby.enable = true;
    yaml.enable = true;
  };
}
