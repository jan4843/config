{ inputs, lib, ... }:
{
  imports = with inputs.self.nixosModules; [
    _base
    _qemu-guest
    _server
  ];

  networking.hostName = "vm";
  nixpkgs.hostPlatform = "x86_64-linux";
  self.autoupgrade.schedule = "Sat 04:00";
  system.stateVersion = lib.trivial.release;
}
