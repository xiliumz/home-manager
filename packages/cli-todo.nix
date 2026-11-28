{
  stdenvNoCC,
  fetchurl,
  lib,
}:
let
  version = "0.27.0";

  platforms = {
    "aarch64-darwin" = {
      arch = "aarch64-apple-darwin";
      sha256 = "1cyky3hzr8km7b9xgx9glmsasz7sp1lq5wcqxr5i5hf0swk05110";
    };
    "aarch64-linux" = {
      arch = "aarch64-unknown-linux-musl";
      sha256 = "1z3dxq5b8r7zv1qphfn77im0bjra5nrv64nb66jzcp9qnscwiljp";
    };
    "x86_64-darwin" = {
      arch = "x86_64-apple-darwin";
      sha256 = "028s6nvfrdpsh65d15z7kgsjpd8zkidhprq95q01m9gk9vrxz3kb";
    };
    "x86_64-linux" = {
      arch = "x86_64-unknown-linux-musl";
      sha256 = "1h9k1knkdgb8afljii5qzcxpiva9487q82dpni9c2q10qgg4r3px";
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
