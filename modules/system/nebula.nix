{ inputs, ... }:
let
  hostName = "kybe";
  keySecretName = "nebula-${hostName}.key";
in
{
  flake.nixosModules.system = { config, ... }: {
    sops.secrets.${keySecretName} = {
      sopsFile = "${inputs.infra}/nebula/store/${hostName}/cert.key";
      owner = config.services.nebula.networks.kybe.group;
      format = "binary";
    };

    services.nebula.networks.kybe = {
      firewall.outbound = [
        {
          host = "any";
          port = "any";
          proto = "any";
        }
      ];

      # general
      staticHostMap."10.42.0.1" = [ "lighthouse.internal.kybe.xyz:4242" ];
      lighthouses = [
        "10.42.0.1"
      ];

      # cert
      ca = "${inputs.infra}/nebula/ca/ca.crt";
      cert = "${inputs.infra}/nebula/store/${hostName}/cert.crt";
      key = config.sops.secrets.${keySecretName}.path;
    };

    systemd.services."nebula@kybe" = {
      after = [ "wireguard-kybe.xyz.service" ];
      bindsTo = [ "wireguard-kybe.xyz.service" ];
    };
  };
}
