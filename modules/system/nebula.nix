{ inputs, ... }:
let
  hostName = "kybe";
  crtSecretName = "nebula-${hostName}.crt";
  keySecretName = "nebula-${hostName}.key";
in
{
  flake.nixosModules.system = { config, ... }: {
    sops.secrets = {
      ${crtSecretName} = {
        sopsFile = "${inputs.infra}/nebula/store/${hostName}/cert.crt";
        owner = config.services.nebula.networks.kybe.group;
        format = "binary";
      };
      ${keySecretName} = {
        sopsFile = "${inputs.infra}/nebula/store/${hostName}/cert.key";
        owner = config.services.nebula.networks.kybe.group;
        format = "binary";
      };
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
      staticHostMap."10.100.0.1" = [ "lighthouse.internal.kybe.xyz:4242" ];
      lighthouses = [
        "10.100.0.1"
      ];

      # cert
      ca = "${inputs.infra}/nebula/ca.crt";
      cert = config.sops.secrets.${crtSecretName}.path;
      key = config.sops.secrets.${keySecretName}.path;
    };

    systemd.services."nebula@kybe" = {
      after = [ "wireguard-kybe.xyz.service" ];
      bindsTo = [ "wireguard-kybe.xyz.service" ];
    };
  };
}
