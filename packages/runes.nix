{
  stdenvNoCC,
  fetchurl,
  lib,
}:
let
  version = "0.3.0";

  # Releases are built for x86_64 Linux only (static musl).
  platforms = {
    "x86_64-linux" = {
      arch = "x86_64-unknown-linux-musl";
      sha256 = "0bgw68d6i4zc23v05siyhyssgqhh56ha3wmf86i00wpp48qdvlhf";
    };
  };
  platform = platforms.${stdenvNoCC.hostPlatform.system} or (throw "unsupported system");
  dir = "runes-${platform.arch}";
in

stdenvNoCC.mkDerivation {
  pname = "runes";
  inherit version;

  src = fetchurl {
    url = "https://github.com/The-Terrans/runes/releases/download/${version}/${dir}.tar.gz";
    inherit (platform) sha256;
  };

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    tar -xzf $src -C $out/bin --strip-components=1 ${dir}/runes ${dir}/runes-tui
    chmod +x $out/bin/runes $out/bin/runes-tui
  '';

  meta = with lib; {
    description = "A small coding agent engine and its terminal UI";
    homepage = "https://github.com/The-Terrans/runes";
    platforms = [ "x86_64-linux" ];
  };
}
