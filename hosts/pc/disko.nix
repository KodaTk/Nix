{ ... }:

{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/disk/by-id/nvme-Samsung_SSD_990_EVO_Plus_2TB_S7U7NU0YA21717B";

    content = {
      type = "gpt";

      partitions = {
        ESP = {
          size = "4G";
          type = "EF00";

          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
          };
        };

        root = {
          size = "100%";

          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];

            subvolumes = {
              "/root" = {
                mountpoint = "/";
                mountOptions = [ "compress=zstd" ];
              };

              "/home" = {
                mountpoint = "/home";
                mountOptions = [ "compress=zstd" ];
              };

              "/nix" = {
                mountpoint = "/nix";
                mountOptions = [ "compress=zstd" ];
              };

              "/swap" = {
                mountpoint = "/swap";
              };
            };
          };
        };
      };
    };
  };
}