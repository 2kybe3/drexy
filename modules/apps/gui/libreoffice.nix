{
  flake.homeModules.kybe = { pkgs, ... }: {
    home.packages = with pkgs; [
      # TODO: change back to libreoffice-qt after hydra rebuild flaky test https://hydra.nixos.org/build/358704876
      libreoffice

      # Spellcheck
      hunspell
      hunspellDicts.de-de
      hunspellDicts.en-us

      # hyphenation
      hyphenDicts.de-de
      hyphenDicts.en-us
    ];
  };
}
