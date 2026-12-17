{
  lib,
  os,
  pkgs,
  ...
}:
let
  caddyfile = pkgs.writeText "litellm-Caddyfile" ''
    {
      admin off
      auto_https disable_redirects
    }

    https://localhost:4443 {
      bind 127.0.0.1 [::1]
      tls internal
      reverse_proxy 127.0.0.1:4000
    }
  '';

  caddyArgs = [
    "${pkgs.caddy}/bin/caddy"
    "run"
    "--config"
    "${caddyfile}"
    "--adapter"
    "caddyfile"
  ];
in
{
  home.packages = [
    pkgs.caddy
  ];

  launchd.agents.litellm-caddy = lib.mkIf (os == "darwin") {
    enable = true;
    config = {
      ProgramArguments = caddyArgs;
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/litellm/caddy.log";
      StandardErrorPath = "/tmp/litellm/caddy.err.log";
    };
  };

  systemd.user.services.litellm-caddy = lib.mkIf (os == "linux") {
    Unit = {
      Description = "Caddy HTTPS proxy for LiteLLM";
      After = [ "litellm.service" ];
    };
    Service = {
      ExecStart = lib.escapeShellArgs caddyArgs;
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };
}
