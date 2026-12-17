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
    };
  }
  // codingSkills.codex;
}
