{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  dbus,
  openssl,
  libGL,
  libxkbcommon,
  vulkan-loader,
  wayland,
  libx11,
  libxcursor,
  libxi,
  libxrandr,
}:
rustPlatform.buildRustPackage rec {
  pname = "cable-uhid-bridge";
  version = "0.1.3";

  src = fetchFromGitHub {
    owner = "baseman70";
    repo = "cable-uhid-bridge";
    tag = "v${version}";
    hash = "sha256-NxShi1PR9ZQgbo2M9sZEBHR0VyLVsshdFw5qwsVr6Co=";
  };

  cargoHash = "sha256-7Wjpst8XeeUS4/nBv5/oETQIXbBdio58MizPq4Z+Y7c=";

  nativeBuildInputs = [
    pkg-config
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    dbus
    openssl
  ];

  # These tests expect a root-owned /bin/sh; the build sandbox shows store
  # files as owned by nobody.
  checkFlags = [
    "--skip=bridge_ui::tests::test_is_safe_executable"
    "--skip=bridge_ui::tests::test_resolve_executable_path_deleted_suffix"
  ];

  # The QR window loads its windowing and GL libraries with dlopen.
  postFixup = ''
    patchelf --add-rpath ${
      lib.makeLibraryPath [
        libGL
        libxkbcommon
        vulkan-loader
        wayland
        libx11
        libxcursor
        libxi
        libxrandr
      ]
    } $out/bin/cable-uhid-bridge
  '';

  meta = {
    description = "Virtual USB FIDO2 token that forwards passkey requests to a phone over caBLE";
    homepage = "https://github.com/baseman70/cable-uhid-bridge";
    license = with lib.licenses; [
      mit
      asl20
    ];
    platforms = lib.platforms.linux;
    mainProgram = "cable-uhid-bridge";
  };
}
