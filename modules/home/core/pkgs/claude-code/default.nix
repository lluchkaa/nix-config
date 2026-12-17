{
  pkgs,
  lib,
  config,
  claude-plugins,
  anthropics-skills,
  caveman,
  matt-pocock-skills,
  superpowers,
  chrome-devtools-mcp,
  ponytail,
  ...
}:
let
  claudePluginsOfficial = "claude-plugins";
  languageSupport = import ./lsps.nix { inherit pkgs lib; };
  codingSkills = import ../coding-skills {
    inherit
      pkgs
      anthropics-skills
      matt-pocock-skills
      superpowers
      ;
  };
in
{
  home.packages = languageSupport.packages;

  home.shellAliases = {
    claude-litellm = ''ANTHROPIC_BASE_URL="http://127.0.0.1:4000" ANTHROPIC_API_KEY="$LITELLM_API_KEY" claude'';
  };

  programs.claude-code = lib.recursiveUpdate {
    enable = true;
    enableMcpIntegration = true;
    configDir = "${config.xdg.configHome}/claude";
    context = ./CLAUDE.md;
    mutableSettings = true;
    plugins = [ ];
    marketplaces = {
      inherit claude-plugins;
      inherit caveman;
      chrome-devtools-plugins = chrome-devtools-mcp;
      inherit ponytail;
    };
    lspServers = languageSupport.servers;
    settings = {
      model = "sonnet";
      editorMode = "vim";
      enabledPlugins = languageSupport.enabledPlugins // {
        "chrome-devtools-mcp@chrome-devtools-plugins" = false;
        "ponytail@ponytail" = true;
      };
      # Task board off: no per-turn CSV in ~/.config/ponytail/band.
      pluginConfigs."ponytail@ponytail".options.ledger = false;
      allowedChannelPlugins = [
        {
          marketplace = claudePluginsOfficial;
          plugin = "telegram";
        }
      ];
      agentPushNotifEnabled = true;
      # env = {
      #   ANTHROPIC_BASE_URL = "http://127.0.0.1:4000/anthropic";
      # };
      statusLine = {
        type = "command";
        command = "starship statusline claude-code";
      };
    };
  } codingSkills.claude;

  # Hides ponytail's band above the prompt (read-only, so `/ponytail band` can't toggle it).
  xdg.configFile."claude/.ponytail-band".text = "off\n";
}
