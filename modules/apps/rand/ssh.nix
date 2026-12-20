{ secrets, ... }: {
  flake.homeModules.kybe =
    {
      config,
      ...
    }:
    {
      home.file = {
        ".ssh/kybe.pub".source = "${secrets}/home/ssh/kybe.pub";
        ".ssh/kybe-old.pub".source = "${secrets}/home/ssh/kybe-old.pub";
      };

      sops.secrets = {
        kybe-priv-ssh = {
          sopsFile = "${secrets}/home/ssh/kybe.key";
          path = ".ssh/kybe";
          format = "binary";
        };
        kybe-old-priv-ssh = {
          sopsFile = "${secrets}/home/ssh/kybe-old.key";
          path = ".ssh/kybe-old";
          format = "binary";
        };
      };

      services.ssh-agent.enable = true;

      programs.ssh = {
        enable = true;

        settings =
          let
            base = {
              User = "kybe";
              IdentitiesOnly = true;
              IdentityFile = "${config.home.homeDirectory}/.ssh/kybe";
            };
          in
          {
            "server" = base // {
              HostName = "ip.kybe.xyz";
            };
            "gitc.kybe.xyz" = base // {
              User = "git";
              Port = 2222;
            };
          };

        enableDefaultConfig = false;
      };
    };
}
