final: prev: {

  #helium = prev.callPackage ./helium { };

  bitwig-studio = prev.bitwig-studio.overrideAttrs (old: {
    version = "6.1.0";
    src = /etc/nixos/pkgs/apps/bitwig-studio-6.1.deb;
  });

}
