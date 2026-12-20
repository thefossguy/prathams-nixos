{
  stdenv,
  lib,
  nixos-artwork,
}:

stdenv.mkDerivation {
  name = "cosmic-configs";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.difference ./. ./default.nix;
  };

  dontPatch = true;
  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    mkdir -p "$out"
    cp -a "$src"/. "$out"/

    filteredFiles=('default.nix')
    for fileToRemove in "''${filteredFiles[@]}"; do
        rm -vf "''${out}/''${fileToRemove}"
    done
  '';

  postInstall = ''
    substituteInPlace "''${out}/share/cosmic/com.system76.CosmicBackground.Light/v1/all" \
        --replace-fail '/path/to/background' '${nixos-artwork.wallpapers.watersplash}/share/backgrounds/nixos/nix-wallpaper-watersplash.png'
    substituteInPlace "''${out}/share/cosmic/com.system76.CosmicBackground.Dark/v1/all" \
        --replace-fail '/path/to/background' '${nixos-artwork.wallpapers.watersplash}/share/backgrounds/nixos/nix-wallpaper-watersplash.png'
  '';
}
