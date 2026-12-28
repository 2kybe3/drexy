{
  flake.nixosModules.system = { pkgs, ... }: {
    services.kanidm = {
      package = pkgs.kanidm_1_12;
      client = {
        enable = true;
        settings.uri = "https://idm.kybe.xyz/";
      };
    };
  };
}
