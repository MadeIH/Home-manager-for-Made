# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      #<home-manager/nixos>
    ];


    nix.settings= {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
      substituters = [
      "https://nyx-cache.chaotic.cx/"
      "https://chaotic-nyx.cachix.org"
     ];
      trusted-public-keys = [
      "nyx.chaotic.cx-1:HfnXAzCv7vvddTvf3nsaujIZgarzbavwflcL0ioZF50="
      "chaotic-nyx.cachix.org-1:HfnXAzCv7vvddTvf3nsaujIZgarzbavwflcL0ioZF50="
     ];
    }; 


    boot.kernelPackages = pkgs.linuxPackages_cachyos;
    
    boot.kernelParams = [
   
     "nvidia-drm.modeset=1"
    ];
    
   
    boot.kernel.sysctl = {
     "vm.swappiness" =  10;
     "vm.vfs_cache_pressure" = 50;
     "fs.file-max"= 2097152;
    };
   
  powerManagement.cpuFreqGovernor = "perfomance";
  hardware.enableRedistributableFirmware = true;

  boot.loader = {    
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
     };

   hardware.graphics = {
     enable = true;  
     enable32Bit = true;
      extraPackages = with pkgs; [
        libvdpau-va-gl
        nvidia-vaapi-driver
      ];
   };


   hardware.nvidia = {
      open = true;
      modesetting.enable = true;
      nvidiaSettings = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      package = pkgs.nvidia_cachyos;
    # package = config.boot.kernelPackages.nvidiaPackages.stable;
     };
  
   networking = {
      hostName = "made-nixlab"; 
      networkmanager.enable = true;
   };

  # Set your time zone.
   time.timeZone = "America/Mazatlan";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  #  Select internationalisation properties.
    i18n.defaultLocale = "en_US.UTF-8";
      console = {
      font = "IBM-Plex-Mono";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
    };
  
  fonts.packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      ibm-plex
      _3270font          
      terminus_font      
      nerd-fonts._3270
     ];

  # Enable the X11 windowing system

  # Configure keymap in X11
   services.xserver.xkb.layout = "us";
  
   console.keyMap = "us";

  # visual env
    
   services.xserver = {
       enable = true;
       videoDrivers = [ "nvidia" ];
      
      displayManager.lightdm = {
        enable = true;
        greeters.slick.enable = true;
      };
   
     windowManager.i3 = {
       enable = true;
       package = pkgs.i3;
       extraPackages = with pkgs; [
         dmenu
	 rofi
	 i3lock
	 i3status
       ];
      };
    };
   
   services.displayManager.defaultSession = "none+i3";

   services.picom = {
     enable = true;
     backend = "glx";
     vSync = true;
     settings = {
      glx-no-stencil = true;
      glx-no-rebind-pixmap = true;
      use-damage = true;
     };
   };
    
   programs.dconf.enable = true;

 
   security.rtkit.enable = true;
   services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
       
  #nixengine
   

   nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";    
    };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."made" = {
      isNormalUser = true;
      description = "made";
      extraGroups = [ "wheel" "networkmanager" "video" "audio" "input" ]; # Enable ‘sudo’ for the user.
      packages = with pkgs; [
       tree
      ];
    };

    # nixpkgs.config.allowUnfree = true;
    #nixpkgs.config.cudaSupport = true;    

    programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
     programs.nix-ld = {
       enable = true;
       libraries = with pkgs; [
          glibc
	  zlib
	  linuxPackages.nvidia_x11
          cudaPackages.cudatoolkit
          cudaPackages.cudnn
          stdenv.cc.cc
        ];
      };  
 
   environment.systemPackages = with pkgs; [
      fastfetch
      neovim
      git
      curl 
      wget
      kdePackages.dolphin
      alacritty
      pavucontrol
      xclip
      nh
      pciutils
      usbutils
    #i3utils
      (polybar.override {
       i3Support = true;
       pulseSupport = true;
       })
      feh
      libnotify
      dunst
      wireplumber
      xdotool
      xorg.xrandr
      nvtopPackages.nvidia
      cpufrequtils
      nix-output-monitor
      nvd
      cudaPackages.cudatoolkit
      cudaPackages.cuda_nvcc
      cudaPackages.cudnn
      unzip
      docker
   ];
   



    programs.nh = {
      enable = true;
      flake = "/etc/nixos/";
      clean = {
        enable = true;
	extraArgs = "--keep 3 --keep-since 7d";
       };
     };

     fileSystems. "/mnt/data" = {
        device = "/dev/disk/by-uuid/C18-083B";
	fsType = "exfat";
	options = [ "defaults" "nofail" ];
      };


     #home-manager.useGlobalPkgs = true;
     #home-manager.useUserPackages = true;
     #home-manager.users.made = import /home/made/.config/home-manager/home.nix;
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
