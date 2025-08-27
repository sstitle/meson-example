{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  pname = "hello-world";
  version = "1.0.0";
  src = ./.;

  nativeBuildInputs = with pkgs; [
    meson
    ninja
    gcc
  ];

  configurePhase = ''
    runHook preConfigure
    meson setup build --prefix=$out
    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild
    meson compile -C build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    meson install -C build
    runHook postInstall
  '';
}
