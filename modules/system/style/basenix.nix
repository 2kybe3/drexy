# https://github.com/tinted-theming/base24/blob/main/styling.md
{ inputs, ... }:
let
  themes = {
    main = {
      themeFile = null;
      theme = "abyssal";
    };

    red-planet = {
      themeFile = null;
      theme = "red-planet";
    };

    testing = {
      # https://github.com/tinted-theming/schemes/tree/spec-0.11/base24
      themeFile = "${inputs.basenix.inputs.schemas}/base24/red-planet.yaml";
      theme = null;
    };
  };

  current = themes.main;

  lib =
    pkgs:
    inputs.basenix.lib.mkLib {
      inherit pkgs;
      inherit (current) theme themeFile;
    };
in
{
  perSystem = { pkgs, ... }: {
    _module.args.basenix = lib pkgs;
  };

  flake.nixosModules.system = { pkgs, ... }: {
    _module.args.basenix = lib pkgs;
  };

  flake.homeModules.kybe =
    { pkgs, inputs', ... }:
    {
      _module.args.basenix = lib pkgs;
      home.packages = [ inputs'.basenix.packages.default ];
    };
}
