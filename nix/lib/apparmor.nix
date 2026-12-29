{ pkgs }:
{
  # Ubuntu only allows user namespaces, which app sandboxes need, to apps
  # with an AppArmor profile. Its own profiles only cover /usr/lib.
  usernsStep =
    { name, exe }:
    let
      profile = pkgs.writeText name ''
        abi <abi/4.0>,
        include <tunables/global>
        profile ${name} ${exe} flags=(unconfined) {
          userns,
        }
      '';
      dest = "/etc/apparmor.d/${name}";
    in
    {
      check = "[ ! -d /etc/apparmor.d ] || cmp -s ${profile} ${dest}";
      message = ''
        sudo install -m644 ${profile} ${dest}
        sudo apparmor_parser -r ${dest}
      '';
    };
}
