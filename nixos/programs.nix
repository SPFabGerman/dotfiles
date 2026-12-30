{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Disable default aliases. For some shells (e.g. fish) these can overwrite user configuration.
  environment.shellAliases = lib.mkForce { };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  # This symlinks the zsh-syntax-highlighting package to /run/current-system/sw/share/zsh-syntax-highlighting/
  environment.pathsToLink = [ "/share/zsh-syntax-highlighting" ];

  programs.fish.enable = true;

  programs.git.enable = true;

  programs.firefox.enable = true;

  security.polkit.enable = true;

  # Enable containerization to support software for other distributions
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    systemService = false;
  };

  # German AusweisApp
  programs.ausweisapp = {
    enable = true;
    openFirewall = true;
  };

  environment.systemPackages =
    with pkgs;
    let
      my-pkgs = inputs.self.packages.x86_64-linux;
      my-neovim = wrapNeovimUnstable neovim-unwrapped {
        autoconfigure = true; # Auto configures necessary code for certain plugins
        autowrapRuntimeDeps = true; # Add plugin dependencies to PATH
        wrapRc = false; # Use userspace configuration
        plugins = with pkgs.vimPlugins; [
          gruvbox-nvim
          everforest
          nvim-lspconfig
          nvim-treesitter.withAllGrammars
          lazydev-nvim
          lean-nvim
          mini-nvim
          snacks-nvim
          # telescope-nvim
          # telescope-ui-select-nvim
          # telescope-fzf-native-nvim
          toggleterm-nvim
        ];
      };
      my-handlr = handlr-regex.overrideAttrs (
        finalAttrs: prevAttrs: {
          src = fetchFromGitHub {
            owner = "SPFabGerman";
            repo = "handlr-regex";
            rev = "528f0a7079ef3fd41f3408f62f52ba9fd378f70e";
            hash = "sha256-z3nnK4gXJmLRxh19k/bFO0ko3Aj/w91wVnn7dbb1/pc=";
          };
          # We remove patches, as my build already includes them.
          # TODO: Can probably be removed soon.
          patches = [ ];
          cargoHash = "sha256-v8BbqpQiqb873AZNxieAytBzzpbXBU+GTd0J3e7OLyY=";
          # We need to override the cargoDeps for the new cargoHash to be recognized.
          # See also https://discourse.nixos.org/t/overriding-version-on-rust-based-package/57445.
          cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) pname src version;
            hash = finalAttrs.cargoHash;
          };
        }
      );
    in
    [
      # Basic Applications
      kitty
      emacs-gtk
      nsxiv # Simple Image Viewer
      my-pkgs.nsxiv-rifle
      vlc
      evince # PDF Viewer
      simple-scan # Scan Utility
      spotify

      # Messaging
      thunderbird
      discord
      signal-desktop

      # File Synchronization (Syncthing itself is enabled via an option above)
      syncthingtray

      # rofi
      fuzzel # Wayland alternative for rofi
      rofimoji # Unicode selection

      # Theming
      papirus-icon-theme
      kdePackages.breeze # TODO: It may be useful to change this to something custom, to not be dependent on all that KDE and QT stuff just for some cursors
      pywal16 # Color generator
      imagemagick # Runtime dependency of pywal

      # Shell Customization (zsh + fish)
      oh-my-posh # Shell Prompt
      zsh-completions
      zsh-syntax-highlighting
      fishPlugins.foreign-env
      fishPlugins.autopair

      # CLI Tools
      fzf # Fuzzy Finder
      fzf-preview
      # Better File Viewer, diffs and Previewers
      bat
      difftastic
      my-pkgs.ctpv
      poppler-utils # (needed by ctpv)
      eza # Better File Lister
      fd # File Find
      ripgrep
      perl5Packages.FileMimeInfo # Mimetype of files
      my-handlr # File Opener
      # entr # Running applications on file change
      renameutils
      trash-cli
      unzip
      dust # Storage Usage Visualizer
      stow # Dotfile Management
      jq # JSON Query
      distrobox # Easy userspace utility to manage containers

      # TUI Applications
      my-neovim
      lf # File Management
      btop # System Resource Viewer
      # pulsemixer # Volume Manager
      wiremix

      # Git Tools
      my-pkgs.git-user
      lazygit

      # Nix Tools
      nixfmt
      nh # Nix Helper
      # nix-search-tv
      my-pkgs.ns # Nix Search
      nix-tree

      # Programming Languages & Tools
      gnumake
      wget
      python3
      go
      gopls
      lua-language-server
      # Rust stuff
      rustc
      cargo
      clippy
      rustfmt
      rust-analyzer
      jre
      # jdk
      lean4

      # LaTeX
      texliveFull
      my-pkgs.pplatex
      texlab
      pdfpc
      ghostscript # Needed by some tools to display latex equations

      # Spell and Grammar checking
      (aspellWithDicts (
        dicts: with dicts; [
          en
          de
        ]
      ))
      languagetool
      ltex-ls-plus
    ];

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.meslo-lg
    vista-fonts
    corefonts
  ];
}
