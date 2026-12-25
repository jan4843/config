{
  config,
  lib,
  pkgs,
  ...
}:
let
  package = config.lib.nixGL.wrap pkgs.eden;
in
{
  home.packages = [ package ];

  self.steam-shortcuts.Eden = {
    script = ''
      LD_PRELOAD= exec ${lib.getExe package}
    '';
    assets = {
      grid.horizontal = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/grid/e68fbb136c3f08827ab31b8d0aee840f.png";
        hash = "sha256-Ud7ofq+2wROpY50S9ZMP2mzq2K+hGwEehsrrZwOszsg=";
      };
      grid.vertical = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/grid/0dd1c4e9020996433b3878818e91f41d.png";
        hash = "sha256-Ft90lu/37Ni00hhQf+I+3lYFQZufA8DN/JEjJPUsQqs=";
      };
      hero = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/hero/efdc3b2b6be168e6fa541a21a142f4bb.png";
        hash = "sha256-+GUpho2Bje/7gKw4yhI3TVAO2pIG9TWS+9j/7oFyW0I=";
      };
      logo = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/logo/39e4c90fb1a22452e2ff69b82363da73.png";
        hash = "sha256-pEa/ZuTphs2sZomicxqefpwOWjpRJjH5axTUcuRhtgc=";
      };
      icon = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/icon/2d0e83ff4f3f14039fa98001d58ec6f9.png";
        hash = "sha256-8x/Bvarh6X7yXBO/s0vQyeMrCeIyDu0U0gvMkk+RR8k=";
      };
    };
  };

  self.backup.paths = [
    "${config.home.homeDirectory}/.config/eden"
    "${config.home.homeDirectory}/.local/share/eden/keys"
    "${config.home.homeDirectory}/.local/share/eden/load" # mods
    "${config.home.homeDirectory}/.local/share/eden/nand"
    "${config.home.homeDirectory}/.local/share/eden/sdmc"
  ];
}
