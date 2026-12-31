# Aurora image machine configuration
{
  config,
  pkgs,
  inputs,
  pkgs-unstable,
  ...
}:
{

  nixpkgs.overlays = [
    inputs.helium-flake.overlays.default
  ];

  imports = [
    ./modules
  ];

  time.timeZone = "Europe/Brussels";
  boot.plymouth.enable = false;

  services.flatpak.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.zsh.enable = true;
  networking.hostName = "aurora";
  users.users."myy4h" = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "kvm"
    ];
    hashedPasswordFile = "/var/lib/aurora/owner-password.hash";
    shell = pkgs.zsh;
  };
  environment.systemPackages = with pkgs; [
    vim
    taisei
    mupdf
    qbittorrent
    yt-dlp
    tmux
    git
    alacritty-graphics
    neovim
    yazi
    rofi
    inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default
    cmake
    ripgrep
    librewolf
    nixfmt
    tree-sitter
    gcc
    fastfetch
    helium
    pkgs-unstable.vesktop
    devenv
    zed-editor
    btop
    mpv
  ];

  fonts.fontconfig.enable = true;
  fonts.packages = with pkgs; [
    inconsolata
    victor-mono
    nerd-fonts.bigblue-terminal
    nerd-fonts.jetbrains-mono
  ];
  services.xserver = {
    enable = true;
    exportConfiguration = true;

    xkb.layout = "fr";
    xkb.variant = "mac";

    extraConfig = ''
      		Section "OutputClass"
      		 Identifier "appledrm"
      		 MatchDriver "apple"
      		 Driver "modesetting"
      		 Option "PrimaryGPU" "true"
               Option "SWcursor" "true"
      		Endsection
      		'';
  };

  console.useXkbConfig = true;

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd start-hyprland";
      user = "greeter";
    };
  };

  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;
  };

  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };
  networking.wireless.iwd.enable = true;

  programs.nm-applet.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # 1. Prevent sleep when the laptop lid is closed
  #services.logind.settings.Login = {
  #HandleLidSwitch = "ignore";
  #HandleLidSwitchExternalPower = "ignore";
  #HandleLidSwitchDocked = "ignore";
  #};

  # 2. Disable all system-wide sleep, suspend, and hibernation (optional, best for servers/always-on use)
  #systemd.sleep.settings.Sleep = {
  #AllowSuspend = "no";
  #AllowHibernation = "no";
  #AllowHybridSleep = "no";
  #AllowSuspendThenHibernate = "no";
  #};

}
