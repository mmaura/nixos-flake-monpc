# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      inputs.home-manager.nixosModules.default
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "PCMathieu"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "fr_FR.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  fonts.packages = with pkgs; [
    pkgs.nerd-fonts._0xproto
    pkgs.nerd-fonts.droid-sans-mono
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mathieu = {
    isNormalUser = true;
    description = "mathieu";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  programs.thunar = {
    enable = true;
    #plugins = [ "thunar-archive-plugin" "thunar-volman" ] ;
  };

  programs.firefox.enable = true;


  programs.hyprland = {
    enable = true;
    withUWSM = true; # recommended for most users
    xwayland.enable = true; # Xwayland can be disabled.
  };

  programs.hyprlock.enable = true;
  programs.waybar.enable = true;
  
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

 #  environment.sessionVariables = {
 #    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "${HOME}/.steam/root/compatibilitytools.d";
 #  };
 #
  environment.variables = {
    AMD_VULKAN_ICD = "RADV";
    RADV_PERFTEST = "aco";
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    mdadm
    kitty
    hyprpaper
    hyprpolkitagent
    xdg-desktop-portal-hyprland
    nwg-look
    rofi
    xpra
    dunst
    wl-clipboard
    grim
    slurp
    xdotool
    ydotool
    home-manager
    adwaita-fonts
    adwaita-icon-theme
    brightnessctl
    bluez
    bluez-tools
    dbus
    numlockx
    networkmanagerapplet
    git
    tealdeer
    xclip
    bat

    openfortivpn
    pcloud
    signal-desktop
    cryptomator
    libreoffice-fresh
    obsidian
    super-slicer
    dbeaver-bin
    vesktop
    #whatsie
    brave
    vscode
    gimp

    pavucontrol
    mpd
    #mpDris2
    ncmpcpp
    
    #ckb-next
    wine
    lutris
    mangohud
    protonup-qt
    #rusty-path-of-building
    path-of-building
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:
  services.gvfs.enable = true;

  services.sunshine.enable = true;
  services.sunshine.autoStart = true;
  services.sunshine.capSysAdmin = true;
  services.sunshine.openFirewall = true;
  services.sunshine.applications = {
    env = {
    PATH = "$(PATH):$(HOME)/.local/bin";
  };
  apps = [
          {
            auto-detach = "true";
            cmd = "/usr/bin/lutris";
            elevated = "false";
            exclude-global-prep-cmd = "false";
            exit-timeout = "5";
            image-path = "/home/mathieu/.config/sunshine/covers/Lutris_icon.png";
            name = "Lutris";
            output = "";
            wait-all = "true";
        }
        {
            auto-detach = "true";
            cmd =  "setsid steam steam://rungameid:109600";
            elevated =  "false";
            exclude-global-prep-cmd =  "false";
            exit-timeout =  "5";
            image-path =  "/home/mathieu/.config/sunshine/covers/igdb_1908.png";
            name =  "Neverwinter";
            output =  "";
            wait-all =  "true";
        }
        {
            auto-detach =  true;
            cmd =  "env LUTRIS_SKIP_INIT=1 lutris lutris:rungameid/44";
            elevated =  false;
            exclude-global-prep-cmd =  false;
            exit-timeout =  5;
            image-path =  "/home/mathieu/.config/sunshine/covers/igdb_125642.png";
            name =  "Path Of Exile 2";
            output =  "";
            wait-all =  true;
        }
        {
            auto-detach =  "true";
            cmd =  "env LUTRIS_SKIP_INIT=1 lutris lutris:rungameid/6";
            elevated =  "false";
            exclude-global-prep-cmd =  "false";
            exit-timeout =  "5";
            image-path =  "/home/mathieu/.config/sunshine/covers/igdb_310958.png";
            name =  "Path of exile";
            output =  "";
            wait-all =  "true";
        }
        {
            detached =  [
                "setsid steam steam://open/bigpicture"
            ];
            image-path =  "steam.png";
            name =  "Steam Big Picture";
        }
  ];

  };


  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.mpd.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 ];

  
  


  #/mnt/Media nfs4 defaults,_netdev,nofail,x-gvfs-show,x-gvfs-name=Media,x-systemd.automount,x-systemd.idle-timeout=5mini 0 0
  fileSystems."/mnt/Media" = {
    device = "192.168.1.22:/mnt/Usb/Media";
    fsType = "nfs4";
    options = [ "x-gvfs-show" "x-gvfs-name=Media" ];
  };

  system.stateVersion = "25.05"; 
}
