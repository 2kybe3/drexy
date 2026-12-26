{
  flake.nixosModules.system.services = {
    printing = {
      enable = true;
      browsing = true;
    };

    avahi.enable = true;
  };
}
