{
  config,
  lib,
  pkgs,
  ...
}:
let
  profile = "default";
  layer = "share/vulkan/implicit_layer.d/VkLayer_LSFGVK_frame_generation.json";

  # https://lsfg-vk.dev/docs/configuration/configuration-options/
  cfg = rec {
    path = "/tmp/lsfg-vk.toml";
    x1 = mk 1;
    x2 = mk 2;
    x3 = mk 3;
    x4 = mk 4;
    mk =
      x:
      builtins.toFile "lsfg-${toString x}x" ''
        # ${toString x}x
        version = 2
        [global]
        [[profile]]
        name = "${profile}"
        multiplier = ${toString x}
        model = "lsfg-3.1"
        performance_mode = true
      '';
  };
in
{
  home.file.".local/${layer}".source = "${pkgs.lsfg-vk}/${layer}";

  systemd.user.sessionVariables = {
    LSFGVK_PROFILE = profile;
    LSFGVK_CONFIG = "/tmp/lsfg-vk.toml";
  };

  systemd.user.services.lsfg-vk-init = {
    Install = {
      WantedBy = [ "default.target" ];
    };
    Service = {
      ExecStart = lib.escapeShellArgs [
        "/bin/sh"
        "-c"
        "cat ${cfg.x1} > ${cfg.path}"
      ];
    };
  };

  self.steam-scripts = {
    "15-lossless" = ''
      case ''${1:-} in
        "Lossless Scaling (1x)") cat ${cfg.x2} > ${cfg.path} ;;
        "Lossless Scaling (2x)") cat ${cfg.x3} > ${cfg.path} ;;
        "Lossless Scaling (3x)") cat ${cfg.x4} > ${cfg.path} ;;
        "Lossless Scaling (4x)") cat ${cfg.x1} > ${cfg.path} ;;
        *) echo "Lossless Scaling ($(grep -o '[0-9]x' ${cfg.path} || echo 1x))" ;;
      esac
    '';
  };

  self.backup.paths = [
    "${config.home.homeDirectory}/.local/share/Steam/steamapps/common/Lossless Scaling/Lossless.dll"
  ];
}
