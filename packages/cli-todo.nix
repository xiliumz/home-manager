{
  stdenvNoCC,
  fetchurl,
  lib,
}:
let
  version = "0.28.0";

  platforms = {
    "aarch64-darwin" = {
      arch = "aarch64-apple-darwin";
      sha256 = "0mqnf3qc9k9ik7f3hvprzjghym34iax5p76x84ldj39nrv0221dh";
    };
    "aarch64-linux" = {
      arch = "aarch64-unknown-linux-musl";
      sha256 = "07f0kclpssxbji28mn77jflwqcdzbwljj468dypmjh03kqdch9gq";
    };
    "x86_64-darwin" = {
      arch = "x86_64-apple-darwin";
      sha256 = "1m97b45iijmy44i8jgmfhi7ld4ra83jwbixghc6y06rlz5y9nk29";
    };
    "x86_64-linux" = {
      arch = "x86_64-unknown-linux-musl";
      sha256 = "0l2vvmdrs3y05kfq08m679qwl2ib7qk565pqbhq66d83b5xvs1ig";
    };
  };
  platform = platforms.${stdenvNoCC.hostPlatform.system} or (throw "unsupported system");
in

stdenvNoCC.mkDerivation {
  pname = "cli-todo";
  inherit version;

  src = fetchurl {
    url = "https://github.com/The-Terrans/cli-todo/releases/download/${version}/cli-todo-${version}-${platform.arch}.tar.gz";
    inherit (platform) sha256;
  };

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    tar -xzf $src -C $out/bin
    chmod +x $out/bin/cli-todo
  '';

  meta = with lib; {
    description = "A simple todo CLI";
    homepage = "https://github.com/The-Terrans/cli-todo";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
  };
}
