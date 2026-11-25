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
    marketplaces.earthtojake = pkgs.text-to-cad.codexPlugin;
  }
  // codingSkills.codex;
}
