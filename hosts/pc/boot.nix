{ pkgs, ... }:

### Special config cuz whoever tf designed my motherboard doesnt know what theyre doing
# replaced grubx64.efi with bootx64.efi in the predictable location.

{
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };

    grub = {
      enable = true;
      device = "nodev";
      splashImage = null;
      efiSupport = true;

      theme = ../../dotfiles/grub/yorha;
      gfxmodeEfi = "2560x1440";

   #extraInstallCommands = ''
   #  ${pkgs.coreutils}/bin/mkdir -p /boot/EFI/BOOT
   #  ${pkgs.coreutils}/bin/cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
   #'';
    };
  };

  console = {
    earlySetup = true;

    colors = [
      "0c0806" # 0: Default background / black
      "b87568" # 1: Errors and warnings / muted red
      "9eaa83" # 2: Success and positive status / sage green
      "c3a875" # 3: Caution and attention / bronze gold
      "829bab" # 4: Information and links / steel blue
      "a18ba0" # 5: Special messages / dusty violet
      "83aaa3" # 6: Secondary information / muted teal
      "dadada" # 7: Default text / warm ivory

      "62564b" # 8: Muted text and disabled elements
      "df8b7b" # 9: Important errors / bright red
      "b9c99a" # 10: Highlighted success / pale sage
      "e2c48e" # 11: Highlighted warnings / pale gold
      "a5bdcc" # 12: Highlighted information / pale steel blue
      "c1a6bd" # 13: Highlighted special messages / pale violet
      "a5c9c0" # 14: Highlighted secondary information / pale teal
      "ebebeb" # 15: Bright default text / warm white
    ];
  };
}


# FIX:
# Compare the two files:
# sha256sum /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
# Copy them over:
# sudo cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI