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

  environment.systemPackages =
    with pkgs;
    let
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
            rev = "b6c3c0f6f10d64c3d2fb7bd0fa633b9a52428f36";
            hash = "sha256-r2d/IE2kdjtLj3bdEfPJWzOykFge25a7FGvT0cymcy8=";
          };
          cargoHash = "sha256-aPc2NCp05uXngoTzXYefqP9KVMqRumt2RYV/Ws/dKpU=";
          version = "0.4.0";
          # We need to override the cargoDeps for the new cargoHash to be recognized.
          # See also https://discourse.nixos.org/t/overriding-version-on-rust-based-package/57445.
          cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) pname src version;
            hash = finalAttrs.cargoHash;
          };
          doCheck = false; # Disable tests, since my version makes many not insignificant code changes that cause tests to fail
        }
      );
    in
    [
      # Basic Applications
      kitty
      emacs-gtk
      nsxiv # Simple Image Viewer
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
      (pkgs.callPackage ./ctpv-fork/ctpv-fork.nix { })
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
      (pkgs.callPackage ./git-user/git-user.nix { })
      lazygit

      # Nix Tools
      nixfmt
      nh
      nix-search-tv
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

      # LaTeX
      texliveFull
      (pkgs.callPackage ./pplatex/pplatex.nix { })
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

  # fonts.enableDefaultPackages = false;
  fonts.packages = with pkgs; [
    # # Default font packages # TODO: There has to be a better way to do that, if we set enableDefaultPackages to false?
    # dejavu_fonts
    # gyre-fonts
    # liberation_ttf
    # unifont
    # noto-fonts-color-emoji
    #
    # # I overwrite the default gnu-freefont with a otf version, since some programs (emacs) work better with it
    # (pkgs.callPackage ./gnu-freefont/gnu-freefont-otf.nix { })

    nerd-fonts.fira-code
    nerd-fonts.meslo-lg
    vista-fonts
  ];
}
