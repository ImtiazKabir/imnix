{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "imkabir";
  home.homeDirectory = "/home/imkabir";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

    
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (pkg.pname or pkg.name) [
      "claude-code"
      "zoom"
  ];


  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    nerd-fonts.martian-mono
    noto-fonts-extra

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')

    man-pages
    man-pages-posix


    vim
    wget
    git
    qutebrowser
    sxiv
    mpv
    yt-dlp
    sioyek
    zellij
    oh-my-posh
    yt-dlp

    xclip
    maim
    slop

    (st.overrideAttrs (oldAttrs: rec {
      src = ./suckless/st;
    }))

    (dmenu.overrideAttrs (oldAttrs: rec {
      src = ./suckless/dmenu;
    }))

    (slstatus.overrideAttrs (oldAttrs: rec {
      src = ./suckless/slstatus;
    }))

    emacs

    clang-tools
    gnumake
    gcc
    gdb
    nasm
    bear

    tree

    ibus-engines.openbangla-keyboard

    pavucontrol
    zoom-us
    unzip
    zip

    direnv
    nix-direnv

    claude-code
    
  ];

  fonts = {
    fontconfig.enable = true;
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';

    ".dwm/autostart.sh".source = ./suckless/dwm/autostart.sh;
    ".config/zellij/config.kdl".source = ./zellij/config.kdl;
    ".emacs.d/init.el".source = ./emacs/init.el;
    ".config/sioyek/keys_user.config".source = ./sioyek/keys_user.config;
    ".config/qutebrowser/config.py".source = ./qutebrowser/config.py;
    ".local/bin".source = ./bin;
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/imkabir/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  home.sessionVariables = {
    EDITOR = "emacs";
  };

  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  programs.zsh = {
    enable = true;
    history.size = 10000;
    enableCompletion = true;
    initContent = ''
      eval "$(direnv hook zsh)"
    '';
  };

  programs.oh-my-posh = {
    enable = true;
    settings = builtins.fromJSON (builtins.readFile ./ohmyposh/theme.json);
    enableZshIntegration = true;
  };

  programs.git = {
    enable = true;
    userName = "ImtiazKabir";
    userEmail = "imtiazkabir.imtiaz@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.gpg = {
    enable = true;
  };
  
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-curses;
    extraConfig = ''
      allow-loopback-pinentry
    '';
  };
}
