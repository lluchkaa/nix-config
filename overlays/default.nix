{
  jj-starship,
  claude-code-nix,
  codex-cli-nix,
  antigravity-flake,
}:
[
  (import ./nix)
  (import ./dmenu)
  (import ./jj-starship { inherit jj-starship; })
  (import ./direnv)
  (import ./text-to-cad)
  claude-code-nix.overlays.default
  codex-cli-nix.overlays.default
  antigravity-flake.overlays.antigravity-cli
]
