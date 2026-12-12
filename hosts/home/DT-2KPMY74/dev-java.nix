{ pkgs, ... }:
{
  home.packages = with pkgs; [
    intellij-idea
  ];
}
