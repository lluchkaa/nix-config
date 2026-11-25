pkgs: _:
let
  version = "0.11.17";
  cad = pkgs.python3Packages.buildPythonApplication {
    pname = "cad";
    inherit version;
    format = "wheel";
    src = pkgs.fetchPypi {
      pname = "cad";
      inherit version;
      format = "wheel";
      python = "py3";
      dist = "py3";
      hash = "sha256-KC9bneQEMTpHbPIHWUWR6uXfRKLYKb1HTXBJUKpfEYQ=";
    };
    dependencies = with pkgs.python3Packages; [
      numpy
      uv
      ezdxf
      pillow
    ];
    makeWrapperArgs = [
      "--set"
      "CAD_UPDATE_CHECK"
      "0"
      "--prefix"
      "PATH"
      ":"
      (pkgs.lib.makeBinPath [ pkgs.uv ])
    ];
  };
  plugin = pkgs.fetchFromGitHub {
    owner = "earthtojake";
    repo = "text-to-cad";
    rev = "d6102722be2f956da5bc55369f164d9e95fd161d";
    hash = "sha256-IA0RxlwYsjVx/HG9pVV3jXk5zjG3y0EvGHgoBIoz4TE=";
  };
  mcpConfig = pkgs.writeText "codex.mcp.json" (
    builtins.toJSON {
      mcpServers.cad = {
        command = "${cad}/bin/cad";
        args = [ "mcp" ];
        startup_timeout_sec = 300;
      };
    }
  );
in
{
  text-to-cad = {
    inherit cad;
    codexPlugin = pkgs.runCommand "text-to-cad-${version}" { inherit version; } ''
      mkdir -p "$out"
      cp -R ${plugin}/. "$out/"
      chmod u+w "$out"
      cp --remove-destination ${mcpConfig} "$out/codex.mcp.json"
    '';
  };
}
