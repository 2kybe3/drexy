{
  flake.nixosModules.system.services = {
    printing = {
      enable = true;
      browsing = true;
    };

    avahi = {
      enable = true;
      openFirewall = true;
      nssmdns4 = false;
    };

    resolved = {
      enable = true;
      settings.Resolve = {
        MulticastDNS = "resolve";
      };
    };
  };
}
