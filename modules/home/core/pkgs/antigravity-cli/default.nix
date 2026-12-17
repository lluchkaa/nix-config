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
  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
    mutableSettings = true;
    settings = {
      context.fileName = [
        "AGENTS.md"
        "CONTEXT.md"
        "GEMINI.md"
      ];
    };
  }
  // codingSkills.antigravity;
}
