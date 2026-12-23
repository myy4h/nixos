{ pkgs, ... }:

{
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;
    useTheme = "half-life";
  };

  programs.fzf.enableZshIntegration = true;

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
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#fayeiha --impure";
      ncg = "sudo nix-collect-garbage";
      nxc = "cd /etc/nixos/";
      vkbc = "nvim ~/.config/vkBasalt/vkBasalt.conf";
      ".." = "cd ..";
      mpvmp = "mpv . --no-video --loop-playlist=force";
      mntcu = "sudo mkdir -p /run/media/culturé && sudo mount -t ntfs-3g /dev/sdd1 /run/media/culturé";
      ff = "fastfetch";
      raiden = "cd /mnt/raiden/";
      mdia = "cd /mnt/media/";
    };

    initContent = ''
      ${builtins.readFile ./zsh-init.zsh}
      source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
    '';

  };
}
