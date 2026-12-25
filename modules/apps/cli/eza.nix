{
  flake.homeModules.kybe = { pkgs, basenix, ... }: {
    programs.eza = {
      enable = true;
      enableZshIntegration = true;

      theme = basenix.themes.eza "kybe";
      git = true;
      icons = "auto";
    };
  };
}
