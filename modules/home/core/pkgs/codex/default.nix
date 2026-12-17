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
      chatgpt_base_url = "https://localhost:4443/chatgpt/backend-api/";
      model_providers.litellm = {
        name = "LiteLLM";
        base_url = "http://127.0.0.1:4000/v1";
        wire_api = "responses";
      };
    };
    profiles.litellm = {
      model_provider = "litellm";
    };
  }
  // codingSkills.codex;
}
