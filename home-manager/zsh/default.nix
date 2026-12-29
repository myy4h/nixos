{ pkgs, ... }:

{
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    useTheme = "half-life";
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = false;

    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      share = true;
    };

    shellAliases = {
      ll = "ls -la";
      la = "ls -A";
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#aurora --impure";
      ncg = "sudo nix-collect-garbage";
      nxc = "cd /etc/nixos/";
      ".." = "cd ..";
      mpvmp = "mpv . --no-video --loop-playlist=force";
      ff = "fastfetch";
    };

    initContent = ''
      ${builtins.readFile ./zsh-init.zsh}
      source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
    '';

  };
}
