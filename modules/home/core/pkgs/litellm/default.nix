{
  config,
  lib,
  os,
  pkgs,
  ...
}:
let
  configPath = "${config.xdg.configHome}/litellm/config.yaml";
  litellmEnvPath = config.sops.templates."litellm.env".path;
  litellmArgs = [
    "${pkgs.litellm}/bin/litellm"
    "--config"
    configPath
    "--host"
    "127.0.0.1"
    "--port"
    "4000"
  ];
in
{
  imports = [
    ./caddy
  ];

  home.packages = [
    pkgs.litellm
  ];

  xdg.configFile."litellm/config.yaml".source = ./config.yaml;

  sops = {
    secrets = {
      anthropic_api_key = { };
      openai_api_key = { };
      gemini_api_key = { };
      nvidia_nim_api_key = { };
      litellm_master_key = { };
    };

    templates."litellm.env".content = ''
      ANTHROPIC_API_KEY=${config.sops.placeholder.anthropic_api_key}
      OPENAI_API_KEY=${config.sops.placeholder.openai_api_key}
      GEMINI_API_KEY=${config.sops.placeholder.gemini_api_key}
      NVIDIA_NIM_API_KEY=${config.sops.placeholder.nvidia_nim_api_key}
      LITELLM_MASTER_KEY=${config.sops.placeholder.litellm_master_key}
    '';
  };

  programs.zsh.initContent = ''
    if [ -r "${config.sops.secrets.litellm_master_key.path}" ]; then
      export LITELLM_API_KEY="$(cat "${config.sops.secrets.litellm_master_key.path}")"
    fi
  '';

  home.activation.litellmLogDir = lib.mkIf (os == "darwin") (
    lib.hm.dag.entryBetween [ "setupLaunchAgents" ] [ "writeBoundary" ] ''
      run mkdir -p /tmp/litellm
    ''
  );

  launchd.agents.litellm = lib.mkIf (os == "darwin") {
    enable = true;
    config = {
      ProgramArguments = [
        "/bin/sh"
        "-c"
        ''
          set -a
          [ -f "${litellmEnvPath}" ] && . "${litellmEnvPath}"
          set +a
          exec ${lib.escapeShellArgs litellmArgs}
        ''
      ];
      WorkingDirectory = "${config.xdg.configHome}/litellm";
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/litellm/litellm.log";
      StandardErrorPath = "/tmp/litellm/litellm.err.log";
    };
  };

  systemd.user.services.litellm = lib.mkIf (os == "linux") {
    Unit = {
      Description = "LiteLLM Proxy";
      After = [ "network-online.target" ];
    };
    Service = {
      ExecStart = lib.escapeShellArgs litellmArgs;
      WorkingDirectory = "${config.xdg.configHome}/litellm";
      EnvironmentFile = [
        "-${litellmEnvPath}"
      ];
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
