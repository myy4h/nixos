{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "myy4h";
        email = "bipbipbop";
      };
      init.defaultBranch = "main";
      safe.directory = "/etc/nixos";
    };
  };
}
