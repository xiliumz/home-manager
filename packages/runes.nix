{
  stdenvNoCC,
  fetchurl,
  lib,
}:
let
  version = "0.6.0";

  # Releases are built for x86_64 Linux only (static musl).
  platforms = {
    "x86_64-linux" = {
      arch = "x86_64-unknown-linux-musl";
      sha256 = "1a8p8y7yd0hb8y276rwjycjc9fwdcqmrz21s8221prrd9kxshbpz";
    };
  };
  platform = platforms.${stdenvNoCC.hostPlatform.system} or (throw "unsupported system");
  dir = "runes-${platform.arch}";
in

stdenvNoCC.mkDerivation {
  pname = "runes";
  inherit version;

  src = fetchurl {
    url = "https://github.com/The-Terrans/runes-releases/releases/download/${version}/${dir}.tar.gz";
    inherit (platform) sha256;
  };

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    tar -xzf $src -C $out/bin --strip-components=1 ${dir}/runes
    chmod +x $out/bin/runes
  '';

  meta = with lib; {
    description = "A small coding agent engine";
    homepage = "https://github.com/The-Terrans/runes";
    platforms = [ "x86_64-linux" ];
  };
}
