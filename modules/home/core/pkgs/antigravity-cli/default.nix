{
  pkgs,
  anthropics-skills,
  matt-pocock-skills,
  superpowers,
  ...
}:
let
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
  home.sessionVariables = {
    GOOGLE_GEMINI_BASE_URL = "http://127.0.0.1:4000";
  };

  home.shellAliases = {
    agy-litellm = ''GEMINI_API_KEY="$LITELLM_API_KEY" agy --settings '{"modelProvider":"gemini"}' '';
  };

  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
    mutableSettings = true;
    settings = {
      # Uncomment with GEMINI_API_KEY set to route agy through LiteLLM (model_list);
      # agy ignores custom endpoints when signed in with a Google Account and
      # refuses to start if modelProvider = "gemini" without GEMINI_API_KEY.
      # modelProvider = "gemini";
      context.fileName = [
        "AGENTS.md"
        "CONTEXT.md"
        "GEMINI.md"
      ];
    };
  }
  // codingSkills.antigravity;
}
