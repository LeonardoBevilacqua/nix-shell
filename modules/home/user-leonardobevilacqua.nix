{
  flake.modules.homeManager.leonardobevilacqua =
    { config, pkgs, ... }:
    let
      homeDirectory = "/Users/leonardobevilacqua";
    in
    {
      home.username = "leonardobevilacqua";
      home.homeDirectory = homeDirectory;
      home.packages = with pkgs; [ gh postgresql ];
      programs.alacritty.enable = true;
      programs.bash = {
        enable = true;
        shellAliases = {
          home-rebuild = "nix run home-manager -- switch --flake ${homeDirectory}/dotfiles/nix-configs/#leonardobevilacqua";
        };
      };
    };
}
