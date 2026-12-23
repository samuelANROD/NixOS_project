# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Sao_Paulo";

  # Select internationalisation properties.
  i18n.defaultLocale = "pt_BR.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "br-abnt2";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # Use the WirePlumber session manager
    #wireplumber.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."samz" = {
    isNormalUser = true;
    description = "samz";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
   environment.systemPackages = with pkgs; [
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     wget
    #devoloper
     git
     jdk
     #python e suas bibliotecas:
     (python3.withPackages (ps: [ ps.debugpy
                                  ps.numpy
                                  ps.matplotlib
                                  ps.pyside6
                                  ps.scipy
                                  ps.astropy
                                  ]))
     #php
     vscodium #opensource_vscode
     #julia
     julia
     #fortran
     gfortran
     fortls

    #DE
     libsForQt5.qtstyleplugin-kvantum
     qt6Packages.qtstyleplugin-kvantum
     p7zip     
   
    #terminal
     fastfetch
     pipes
     tty-clock
     cava
     btop
     tree       # mostra pastas e arquivos em formato de árvore
     eza        # ls moderno, com cores e ícones
     bat        # cat com cores e numeração de linhas
     fd         # find mais simples e rápido
     lazygit    # interface de git dentro do terminal
     neovim     # editor de texto de termina

     #neovim e ferramentas de apoio
     gcc                   # compilador de C e C++
     gdb                   # debugger para C e C++
     cmake                 # sistema de build para projetos C/C++ maiores
     gnumake               # ferramenta make, usada por plugins e projetos em C
     ripgrep               # busca texto dentro dos arquivos (grep rápido)
     fzf                   # busca fuzzy: filtra listas digitando pedaços
     tree-sitter           # compila os parsers de sintaxe (cores do código)
     nodejs                # alguns plugins e LSPs precisam dele
     unzip                 # descompacta arquivos que alguns plugins precisam
     wl-clipboard          # copiar/colar entre o Neovim e o sistema (Wayland)
     basedpyright          # LSP do Python (autocomplete, erros, documentação)
     ruff                  # linter e formatador de Python
     clang-tools           # clangd (LSP de C/C++) e clang-format (formatador)
     nil                   # LSP do Nix (ajuda ao editar o configuration.nix)
     nixfmt                # formatador de código Nix
     lua-language-server   # LSP de Lua (para editar o init.lua sem erros falsos)
     stylua  
   ];

 #steam for games  
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
   };

 #desempenho em jogos
  programs.gamemode.enable = true;

 #pkgs NixOS
  nixpkgs.config.allowUnfree = true;

 #flatpak
  services.flatpak.enable = true;

 #ollama
  services.ollama = {
    enable = true;
   };

 #limpeza automatica (dia 1 e 15, as 3h)
  nix.gc = {
    automatic = true;
    dates = "*-*-1,15 03:00";
    options = "--delete-older-than 14d";
    persistent = true;
  };
  nix.settings.auto-optimise-store = true;

 #limita os logs do systemd
  services.journald.extraConfig = ''
    MaxRetentionSec=14day
    SystemMaxUse=500M
  '';

  #fontes
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    inter
  ];

  #trim do SSD
  services.fstrim.enable = true;

  	 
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
