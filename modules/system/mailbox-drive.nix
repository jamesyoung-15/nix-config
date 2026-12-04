# mailbox.org Drive via WebDAV (davfs2), mounted manually on demand.
# See https://kb.mailbox.org/en/private/drive/webdav-for-linux/
#
#   mount /media/mailbox-drive     # prompts for username + app password (2FA)
#   umount /media/mailbox-drive
#
# Credentials are not stored yet. Later: render ~/.davfs2/secrets or
# /etc/davfs2/secrets via sops-nix.
{ ... }:

let
  user = "jamesyoung";
  mountPoint = "/media/mailbox-drive";
  # Mount the personal folder directly instead of the Userstore root.
  driveFolder = "James Young";
in
{
  services.davfs2 = {
    enable = true; # davfs2 pkg, setuid mount.davfs wrapper, davfs2 group
    settings.globalSection = {
      if_match_bug = true;
      use_locks = false;
      cache_size = 50;
      table_size = 4096;
      delay_upload = 10;
      gui_optimize = true;
      buf_size = 64;
    };
  };

  # `noauto` + `user`: not mounted at boot, the user can mount it without sudo.
  fileSystems.${mountPoint} = {
    device = "https://dav.mailbox.org/servlet/webdav.infostore/Userstore/${driveFolder}";
    fsType = "davfs";
    noCheck = true;
    options = [
      "noauto"
      "user"
      "rw"
      "uid=${user}"
      "gid=users"
      "_netdev"
    ];
  };

  systemd.tmpfiles.rules = [ "d ${mountPoint} 0755 ${user} users -" ];

  # Required for non-root users to run mount.davfs.
  users.users.${user}.extraGroups = [ "davfs2" ];
}
