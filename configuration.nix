# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  pkgs-unstable,
  luciole,
  helium-flake,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
    ./disk.nix
    luciole.nixosModules.default
  ];

  nixpkgs.overlays = [
    (import ./pkgs/default.nix)
    helium-flake.overlays.default
  ];

  programs.luciole.enable = true;

  #virtualisation.vmware.host.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  boot.kernelPackages = pkgs.linuxPackages_7_3;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  # networking.wireless.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Brussels";

  i18n.defaultLocale = "en_US.UTF-8";

  #services.xserver.enable = true;
  services.xserver.videoDrivers = [ "amdgpu" ];

  #services.desktopManager.plasma6.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  programs.dconf.enable = true;

  services.xserver.desktopManager.xfce = {
    enable = true;
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  networking.nameservers = [
    "1.1.1.1"
    "9.9.9.9"
  ];
  networking.networkmanager.dns = "none";
  networking.dhcpcd.extraConfig = "nohook resolv.conf";

  console.keyMap = "fr-latin1";

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."fayeiha" = {
    isNormalUser = true;
    description = "fayeiha";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      kdePackages.kate
      #  thunderbird
    ];
    shell = pkgs.zsh;
  };

  users.users.root.shell = pkgs.zsh;
  programs.zsh.enable = true;
  programs.firefox.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  nixpkgs.config.allowUnfree = true;

  services.flatpak.enable = true;

  services.mullvad-vpn.enable = false;
  services.gvfs.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    kitty
    helium
    pkgs-unstable.yazi
    pkgs-unstable.yt-dlp
    #mullvad-vpn
    #qutebrowser
    #bitwig-studio
    libnotify
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.bigblue-terminal
    nerd-fonts.departure-mono
    inconsolata
    #nerd-fonts.iosevka-term
  ];

  fonts.fontconfig.enable = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  boot.loader.systemd-boot.configurationLimit = 7;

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

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
