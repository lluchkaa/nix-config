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
  programs.codex = {
    enable = true;
    enableMcpIntegration = true;
    context = " ";
    mutableSettings = true;
    settings = {
      approval_policy = "on-request";
      approvals_reviewer = "auto_review";
      model_providers.litellm = {
        name = "LiteLLM";
        base_url = "http://127.0.0.1:4000/v1";
        env_key = "LITELLM_API_KEY";
        env_key_instructions = "Set LITELLM_API_KEY to a key accepted by the local LiteLLM proxy.";
        wire_api = "responses";
      };
    };
    profiles.litellm = {
      model = "ollama_chat/qwen3.5:9b";
      model_provider = "litellm";
    };
  }
  // codingSkills.codex;
}
