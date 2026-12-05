{lib, inputs, ...}: {
  config,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;
  cfg = config.homeManagerModules.graphical;
in {
  options.homeManagerModules.graphical = {
    enable = mkEnableOption "graphical";
  };

  config = mkIf cfg.enable {
    nixpkgs.config.allowUnfree = true;
    # https://github.com/nix-community/home-manager/issues/2942#issuecomment-1119760100
    nixpkgs.config.allowUnfreePredicate = pkg: true;
    # First we activate home-manager
    programs.home-manager.enable = true;

    programs.browserpass = {
      enable = true;
      browsers = ["firefox"];
    };

    programs.firefox = {
      enable = true;
      profiles.default = {
        settings."toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        userChrome = ''
          /* Tabs are displayed in the tree-style sidebar. */
          #TabsToolbar {
            visibility: collapse !important;
          }
        '';
      };
    };

    programs.direnv = {
      enable = true;
      enableBashIntegration = true; # see note on other shells below
      nix-direnv.enable = true;
    };

    # Neovim running in Kitty inherits this font.  The regular OpenDyslexic
    # face is proportional, so use its genuinely monospaced Nerd Font variant
    # for terminal cells and coding glyphs.
    programs.kitty = {
      enable = true;
      font.name = "OpenDyslexicM Nerd Font Mono";
      settings = {
        enable_audio_bell = false;
      };
    };

    programs.vscode = {
      enable = true;
      package = pkgs.vscode.fhsWithPackages (ps: with ps; [rustup zlib openssl.dev pkg-config]);
    };

    # programs.obsidian.enable = true;

    home.packages = with pkgs; [
      # Texteditors / IDE
      # myVscode

      # Terminal
      sakura
      ghostty
      nerd-fonts.open-dyslexic

      # PDF reader
      pdftk
      evince

      # Tools
      bat # cat with colors for code
      cloc
      pass
      nitrokey-app
      jq
      tree
      man-pages
      gcc
      wget
      gdb
      direnv
      entr
      pandoc
      nvtopPackages.full

      # Nix file formating
      # nixfmt-classic

      # GUI applications
      calibre

      signal-desktop
      rofi
      flameshot # Screenshot

      # Photo
      darktable

      # Messaging
      # discord
      vesktop

      telegram-desktop
      element-desktop

      # Dev / productivity
      # unstable.super-productivity

      lazygit
      meld
      # inputs.nixos-unstable.legacyPackages.x86_64-linux.obsidian
      # jetbrains.pycharm-oss
    ];
  };
}
