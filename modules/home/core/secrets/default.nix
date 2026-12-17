{
  config,
  pkgs,
  ...
}:
{
  home.packages = [
    pkgs.age
    pkgs.sops
  ];

  sops = {
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    defaultSopsFile = ../../../../secrets.yaml;
  };
}
