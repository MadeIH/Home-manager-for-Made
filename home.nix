{ inputs, config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "made";
  home.homeDirectory = "/home/made";


  imports = [

   ]; 
   

  
 nixpkgs.config.allowUnfree = true; 

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.
  #home.backupFileExtension = "backup";
  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
            
            (symlinkJoin {
      name = "clion-nova-patched";
      paths = [ jetbrains.clion ];
      buildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/clion \
          --prefix LD_LIBRARY_PATH : "${stdenv.cc.cc.lib}/lib:${zlib}/lib:${icu}/lib"
      '';
    })
            
            
            cmake
            ninja
            pkg-config

            clang-tools
            valgrind
            patchelf
   
            gnumake 
            gcc
            gdb
            lldb
            
            pkgs.jetbrains-toolbox 

         #non-devs
	 # CLI Ergonomics and Analysis
           btop
           ripgrep
            fd
           eza
           bat
           fzf
           jq

	 # another
	      
           lmstudio
   
    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    #i # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  programs.git = {
    enable = true;
    userName = "MadeUH";
    userEmail = "omarvaleriolopez@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = true;
    };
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
  #  /etc/profiles/per-user/made/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
     EDITOR = "neovim";
     NH_HOME_FLAKE = "/home/made/.config/home-manager";
     NH_FLAKE = "/etc/nixos";
      
 };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
