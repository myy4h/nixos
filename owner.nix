# Aurora image machine configuration
{pkgs, inputs, ... }: {

  nixpkgs.overlays = [
        inputs.helium-flake.overlays.default
    ]; 
 programs.zsh.enable = true;
  networking.hostName = "aurora";
  users.users."myy4h" = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPasswordFile = "/var/lib/aurora/owner-password.hash";
    shell = pkgs.zsh;
  };
  	environment.systemPackages = with pkgs; [
		vim
		xfce4-pulseaudio-plugin
		pavucontrol
		git
		alacritty-graphics
		neovim
		yazi
		rofi
		cmake
        librewolf
        tree-sitter
        gcc
        fastfetch
        helium
	];

    fonts.fontconfig.enable = true;
    fonts.packages = with pkgs; [
        inconsolata
        victor-mono
    ];
	services.xserver = { 
		enable = true;
		desktopManager.xfce.enable = true;
		displayManager.startx.enable = true;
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
			command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd 'startx /run/current-system/sw/bin/startxfce4'";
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
	
	programs.nm-applet.enable = true;

	services.pipewire = {
		enable = true;
		alsa.enable = true;
		pulse.enable = true;
	};

}
