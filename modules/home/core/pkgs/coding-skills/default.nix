{
  pkgs,
  anthropics-skills,
  matt-pocock-skills,
  superpowers,
}:
let
  skills = {
    grilling = "${matt-pocock-skills}/skills/productivity/grilling";
    grill-me = "${matt-pocock-skills}/skills/productivity/grill-me";
    grill-with-docs = "${matt-pocock-skills}/skills/engineering/grill-with-docs";
    improve-codebase-architecture = "${matt-pocock-skills}/skills/engineering/improve-codebase-architecture";
    codebase-design = "${matt-pocock-skills}/skills/engineering/codebase-design";
    skill-creator = "${anthropics-skills}/skills/skill-creator";
    docx = "${anthropics-skills}/skills/docx";
  };
  superpowersSkills = pkgs.lib.mapAttrs (name: _: "${superpowers}/skills/${name}") (
    pkgs.lib.filterAttrs (
      name: type: type == "directory" && builtins.pathExists "${superpowers}/skills/${name}/SKILL.md"
    ) (builtins.readDir "${superpowers}/skills")
  );
in
{
  claude = {
    inherit skills;
    marketplaces.superpowers-dev = superpowers;
    settings.enabledPlugins."superpowers@superpowers-dev" = true;
  };
  codex = {
    # Preserve Superpowers precedence when upstream adds a curated skill name.
    skills = skills // superpowersSkills;
    marketplaces.earthtojake = pkgs.text-to-cad.codexPlugin;
  };
  antigravity = {
    skills = skills // superpowersSkills;
  };
}
