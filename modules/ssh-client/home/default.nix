{ config, lib, ... }:
{
  options.self.ssh-client = {
    config = lib.mkOption {
      type = lib.types.lines;
      default = "";
    };
  };

  config = {
    home.file.".ssh/config".text = ''
      Include config@local
      ${config.self.ssh-client.config}
    '';
  };
}
