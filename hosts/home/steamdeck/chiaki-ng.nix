{
  config,
  lib,
  pkgs,
  ...
}:
let
  package = config.lib.nixGL.wrap pkgs.chiaki-ng;
in
{
  home.packages = [ package ];

  self.steam-shortcuts.chiaki-ng = {
    script = ''
      LD_PRELOAD= exec ${lib.getExe package}
    '';
    assets = {
      grid.horizontal = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/grid/9111ec4aae8cd54acf89f011eee3c164.png";
        hash = "sha256-P5fiBaf2mxsE+wKcMPMOKq1fQrisRZA+D0T3wp/JLQA=";
      };
      grid.vertical = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/grid/346cf5bb8dff3e90e2c4df81a83701cf.png";
        hash = "sha256-M3Ts/NEtb3gqE5Oitnlka0eM9MoP/MonzMNIiRHXYgQ=";
      };
      hero = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/hero/9884dfd73a2471545e0c3f8c14177a04.png";
        hash = "sha256-xhlruBvQ7zXm/6biw9NWu3fXCluN0OostBD+4AjVO5o=";
      };
      logo = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/logo/3c3f2ea09d67f0f3bc5a37b03ca91177.png";
        hash = "sha256-y85stCzNCGu8Q5c5eOQvgCCclDFNkTwL6A6eYgwrd/M=";
      };
      icon = pkgs.fetchurl {
        url = "https://cdn2.steamgriddb.com/icon/c58aa7403da471ad796cf64288404006.png";
        hash = "sha256-orWdtyWIPs/8nkCSXsrEWC+R4ZvgwYn1j6vdHc9myH0=";
      };
    };
  };

  self.backup.paths = [
    "${config.home.homeDirectory}/.config/Chiaki"
  ];
}
