{
  flake.homeModules.kybe =
    {
      pkgs,
      basenix,
      ...
    }:
    {
      home = {
        file.".config/supersonic/themes/kybe.toml".source = basenix.themes.supersonic "kybe";
        packages = [
          pkgs.supersonic
        ];
      };

      services = {
        mpd-mpris.enable = true;
        mpd = {
          enable = true;
          network.startWhenNeeded = true;
          extraConfig = ''
            audio_output {
              type "pulse"
              name "PulseAudio"
            }
          '';
        };
      };
    };
}
