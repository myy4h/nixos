{
  ...
}:
let
  optionsEx = [
    "noatime"
    "nofail"
    "noauto"
    "uid=1000"
    "gid=100"
    "umask=022"
    "x-systemd.automount"
    "x-systemd.idle-timeout=60"
    "x-systemd.device-timeout=5"
  ];
in
{

  fileSystems."/mnt/raiden" = {
    device = "/dev/disk/by-uuid/E0F43E18F43DF200";
    fsType = "ntfs-3g";
    options = [
      "nofail"
      "noatime"
      "uid=1000"
      "gid=100"
      "umask=022"
      "exec"
    ];
  };

  fileSystems."/mnt/media/otacon" = {
    device = "/dev/disk/by-uuid/FA683A2900A6275D";
    fsType = "ntfs-3g";
    options = optionsEx;
  };

  fileSystems."/mnt/media/culture" = {
    device = "/dev/disk/by-uuid/A0100DF6100DD3E6";
    fsType = "ntfs-3g";
    options = optionsEx;
  };

  fileSystems."/mnt/media/fofo" = {
    device = "/dev/disk/by-uuid/86A8199CA8198BB5";
    fsType = "ntfs-3g";
    options = optionsEx;
  };

}
