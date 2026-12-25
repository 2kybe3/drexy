{
  flake.nixosModules.system =
    {
      config,
      ...
    }:
    {
      services.xserver.videoDrivers = [ "nvidia" ];
      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
        };
        nvidia = {
          open = false;
          nvidiaSettings = true;
          modesetting.enable = true;
          package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
          # package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          #   version = "580.196.11";
          #   sha256_64bit = "sha256-/8mehS0xzA0B0kajU3TI/xgDW0rbMo6tTNBu+HjaxX4=";
          #   sha256_aarch64 = "";
          #   openSha256 = "";
          #   settingsSha256 = "sha256-ofNYUxXGOtC5F1X1C04pd/3JFV931ovWDatkiId9nzA=";
          #   persistencedSha256 = "";
          # };
        };
      };
    };
}
