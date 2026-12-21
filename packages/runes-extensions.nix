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
      sha256 = "0pdfpsaqkbrpqnkwnm6cc521r4iggj7nvpmiikr5hlx9p1nbd14v";
    };
  };
  platform = platforms.${stdenvNoCC.hostPlatform.system} or (throw "unsupported system");
  dir = "runes-extensions-${platform.arch}";
in

stdenvNoCC.mkDerivation {
  pname = "runes-extensions";
  inherit version;

  src = fetchurl {
    url = "https://github.com/The-Terrans/runes-releases/releases/download/${version}/${dir}.tar.gz";
    inherit (platform) sha256;
  };

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    tar -xzf $src -C $out/bin --strip-components=1 \
      ${dir}/runes-tui \
      ${dir}/runes-chatgpt \
      ${dir}/runes-openrouter
    chmod +x $out/bin/runes-tui $out/bin/runes-chatgpt $out/bin/runes-openrouter
  '';

  meta = with lib; {
    description = "Terminal UI and provider extensions for runes";
    homepage = "https://github.com/The-Terrans/runes-extensions";
    platforms = [ "x86_64-linux" ];
  };
}
