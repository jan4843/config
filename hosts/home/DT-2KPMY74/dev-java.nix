{ pkgs, ... }:
{
  home.packages = with pkgs; [
    jdk
    intellij-idea
  ];
}
