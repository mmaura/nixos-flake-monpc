{ config, pkgs, ...}:
let 
    dotfiles = "${config.home.homeDirectory}/dotfiles/config";
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
    configs =  {
        hypr = "hypr";
        rofi = "rofi";
    };
in
{
    home.username = "mathieu";
    home.homeDirectory = "/home/mathieu";
    programs.git.enable = true;
    home.stateVersion = "25.05";
    programs.bash = {
        enable = true;
        shellAliases = {
            btw = "echo j utilise nixos";
        };
    };

    xdg.configFile =  builtins.mapAttrs 
      (name: subpath:{
        source = create_symlink "${dotfiles}/${subpath}/";
        recursive = true;
      })
      configs;

    home.packages = with pkgs; [
        neovim
        ripgrep
        nixpkgs-fmt
        #nodejs
        #gcc
    ];
}