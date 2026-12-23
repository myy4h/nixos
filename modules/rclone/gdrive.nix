# Google Drive mounted as a normal folder, using rclone.
# One-time login per user:  rclone config   (name the remote "gdrive")
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.services.gdrive-mount;
in
{
  options.services.gdrive-mount = {
    enable = lib.mkEnableOption "Google Drive mount via rclone";

    remote = lib.mkOption {
      type = lib.types.str;
      default = "gdrive";
      description = "Name of the remote created with `rclone config`.";
    };

    mountPoint = lib.mkOption {
      type = lib.types.str;
      default = "%h/GoogleDrive";
      description = "Where to mount the drive. %h is the user's home directory.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.rclone ];

    # Provides the setuid fusermount3 wrapper needed for user mounts.
    programs.fuse.enable = true;

    systemd.user.services.gdrive-mount = {
      description = "Google Drive (rclone mount)";
      wantedBy = [ "default.target" ];

      # Skip users who have not run `rclone config` yet.
      unitConfig.ConditionPathExists = "%h/.config/rclone/rclone.conf";
      # Keep retrying, e.g. while the network is still coming up.
      startLimitIntervalSec = 0;

      # rclone must find the wrapped fusermount3 in /run/wrappers/bin.
      path = [ "/run/wrappers" ];

      serviceConfig = {
        Type = "notify";
        ExecStartPre = ''${pkgs.coreutils}/bin/mkdir -p "${cfg.mountPoint}"'';
        ExecStart = lib.concatStringsSep " " [
          "${pkgs.rclone}/bin/rclone mount"
          ''"${cfg.remote}:" "${cfg.mountPoint}"''
          "--vfs-cache-mode full"
          "--vfs-cache-max-size 10G"
          "--vfs-cache-max-age 72h"
          "--dir-cache-time 72h"
          "--poll-interval 30s"
        ];
        Restart = "on-failure";
        RestartSec = 15;
      };
    };
  };
}
