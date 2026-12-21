{ inputs, ... }:

{
  # maybe does or does not work, idk, bambu lab doesnt start either way, ive tried everything, the nixpkg one also doesnt start, same error, kms, appimage here i come.
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  services.flatpak = {
    enable = true;

    packages = [
      "com.bambulab.BambuStudio"
    ];
  };
}
