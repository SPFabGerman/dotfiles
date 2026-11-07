{
  fetchFromGitea,
  file,
  findutils,
  gnugrep,
  nsxiv,
  python3,
  writeShellApplication,
}:
let
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "nsxiv";
    repo = "nsxiv-extra";
    rev = "82d7d2812d499bcc6778df7a58a7ffb97e2d3f93";
    hash = "sha256-Wb6CHtPfJCc5KC0ToRHJmtPh1XTJTQoZpHtAS1l8aKI=";
  };
in
writeShellApplication {
  name = "nsxiv-rifle";
  runtimeInputs = [
    file
    findutils
    gnugrep
    nsxiv
    python3
  ];
  text = builtins.readFile "${src}/scripts/nsxiv-rifle/nsxiv-rifle";
}
