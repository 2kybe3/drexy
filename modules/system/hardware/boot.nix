{
  flake.nixosModules.system = { pkgs, ... }: {
    boot = {
      kernelPackages = pkgs.linuxPackages_7_3;

      loader.systemd-boot = {
        enable = true;
        memtest86.enable = true;
      };
    };
  };
}
