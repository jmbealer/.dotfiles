{
  config,
  pkgs,
  inputs,
  ...
}: {
  # Shared user environment baseline: CLI tools, terminal
  # apps, and user-agnostic program settings. Personal
  # preferences (themes, mime apps, sops) live in
  # home/users/<name>/default.nix.

  home = {
    packages = with pkgs; [
      adwaita-qt6 # Qt6 Adwaita style
    ];

    # Aliases specifically for Eza
    shellAliases = {
      l = "eza";
      lt = "eza --tree --level=2";
      tree = "eza --tree";
      # ls = "eza"; # why should delete: eza is already aliased to ls by enableBashIntegration? Check docs.
    };
  };

  # Silence Home Manager news updates on rebuild
  news.display = "silent";

  programs = {
    # Terminal File Manager (Yazi)
    yazi = {
      enable = true;
      enableBashIntegration = true;
      package = pkgs.yazi.override { _7zz = pkgs._7zz-rar; };
      plugins = with pkgs.yaziPlugins; {
        full-border = full-border;
        starship = starship;
        ouch = ouch;
        mediainfo = mediainfo;
        piper = piper;
      };
      initLua = ''
        require("full-border"):setup()
        require("starship"):setup()
      '';
      keymap = {
        mgr.prepend_keymap = [
          {
            on = [ "C" ];
            run = "plugin ouch";
            desc = "Compress with ouch";
          }
        ];
      };
      settings = {
        mgr = {
          show_hidden = true;
          show_symlink = true;
          sort_dirs_first = true;
        };
        open = {
          prepend_rules = [
            {
              mime = "image/*";
              use = "image";
            }
            {
              mime = "application/epub+zip";
              use = "ebook";
            }
            {
              url = "*.epub";
              use = "ebook";
            }
          ];
        };
        opener = {
          image = [
            {
              run = ''loupe "$@"'';
              orphan = true;
              desc = "Open Image with Loupe";
            }
          ];
          ebook = [
            {
              run = ''zathura "$@"'';
              orphan = true;
              desc = "Read Ebook with Zathura";
            }
          ];
        };
        plugin = {
          prepend_preloaders = [
            {
              mime = "{audio,video}/*";
              run = "mediainfo";
            }
          ];
          prepend_previewers = [
            {
              url = "*.md";
              run = ''piper -- CLICOLOR_FORCE=1 glow -w=$w -s=dark "$1"'';
            }
            {
              url = "*.epub";
              run = ''piper -- ebook-meta "$1"'';
            }
            {
              mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
              run = "ouch";
            }
            {
              mime = "{audio,video}/*";
              run = "mediainfo";
            }
            {
              url = "*/";
              run = ''piper -- eza -TL=2 --color=always --icons=always --group-directories-first --no-quotes -a "$1"'';
            }
          ];
        };
      };
    };

    # Fuzzy Finder (Ctrl+R replacement)
    fzf = {
      enable = true;
      enableBashIntegration = true;
    };

    # Smarter 'cd'
    zoxide = {
      enable = true;
      enableBashIntegration = true;
    };

    # Per-directory environment variables
    # direnv = {
    #   enable = true;
    #   nix-direnv.enable = true;
    #   enableBashIntegration = true;
    # };

    # Fast 'command-not-found' replacement
    nix-index = {
      enable = true;
      enableBashIntegration = true;
    };

    # Multi-shell completion binary (powers modern CLI completions)
    carapace = {
      enable = true;
      enableBashIntegration = false;
    };

    # Shell Prompt (Starship)
    starship = {
      enable = true;
      enableBashIntegration = true;
      settings = {};
    };

    # LS_COLORS Support
    dircolors = {
      enable = true;
      enableBashIntegration = true;
    };

    # Modern 'ls' replacement (Eza)
    eza = {
      enable = true;
      icons = "auto";
      enableBashIntegration = true;
      git = true;
      extraOptions = [
        "--group-directories-first"
        "--no-quotes"
        "--header"
        "--git-ignore"
        "--icons=always"
        "--classify"
        "--hyperlink"
        "--all"
        "--long"
      ];
    };

    # Terminal Emulator (Foot)
    foot = {
      enable = true;
      settings = {
        main = {
          # font = "IosevkaTerm NF:size=12"; # why should delete: Using default font
          # theme = "nvim-dark"; # why should delete: Using custom colors
        };
        colors = {
          cursor = "ffffff 7030af";
          foreground = "ffffff";
          background = "000000";
          selection-foreground = "ffffff";
          selection-background = "7030af";
          urls = "c6daff";

          regular0 = "000000";
          regular1 = "ff5f59";
          regular2 = "44bc44";
          regular3 = "d0bc00";
          regular4 = "2fafff";
          regular5 = "feacd0";
          regular6 = "00d3d0";
          regular7 = "ffffff";

          bright0 = "1e1e1e";
          bright1 = "ff5f5f";
          bright2 = "44df44";
          bright3 = "efef00";
          bright4 = "338fff";
          bright5 = "ff66ff";
          bright6 = "00eff0";
          bright7 = "989898";

          "16" = "fec43f";
          "17" = "ff9580";
        };
      };
    };

    # Web Browser (Floorp)
    floorp.enable = true;

    # Version Control (Git)
    git = {
      enable = true;
      settings = {
        user.name = "jmbealer";
        user.email = "jmbealer11@gmail.com";
        init.defaultBranch = "main";
      };
    };

    # Modern Diff Viewer (Delta)
    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        line-numbers = true;
        side-by-side = true;
      };
    };

    # LS_COLORS Generator (Vivid)
    vivid.enable = true;
  };
}
