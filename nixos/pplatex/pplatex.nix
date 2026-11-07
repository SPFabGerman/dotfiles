# This is based on the (now dropped) nixpkgs derivation for pplatex.
# The main change is that I use a more up-to-date fork.
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  pcre2,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pplatex";
  version = "1.3.0";

  src = fetchFromGitHub {
    owner = "dpezto";
    repo = "pplatex";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-R0row0kcyX4fZfs5TTJPENR3b7MsZ7ThmWjIuphFAIs=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    pcre2
  ];

  installPhase = ''
    runHook preInstall
    install -Dm555 src/pplatex "$out"/bin/pplatex
    ln -s "$out"/bin/pplatex "$out"/bin/ppdflatex
    ln -s "$out"/bin/pplatex "$out"/bin/ppluatex
    runHook postInstall
  '';

  meta = {
    description = "Tool to reformat the output of latex and friends into readable messages";
    mainProgram = "pplatex";
    homepage = "https://github.com/dpezto/pplatex";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
  };
})
