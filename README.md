# GitButler for Nix

This flake packages the [GitButler CLI](https://gitbutler.com) and its matching
agent skill. Run `nix develop` to use `but` and `nixfmt` in this checkout.

## Use the packages

Add `inputs.but.url = "github:dataclique/but.nix";` to your flake. In a shell
for `system`, use the packages directly:

```nix
pkgs.mkShell {
  packages = [ but.packages.${system}.gitbutler-cli ];
  WORKSPACE_GITBUTLER_SKILL = but.packages.${system}.skill;
}
```

`packages.<system>.default` is the CLI. The skill output contains `SKILL.md` and
`references/`. The Data Clique workspace links that directory at
`.agents/skills/gitbutler` on shell entry. Consumers own editor configuration
and project guidance. Use GitHub native stacks for dependent pull requests.

`packages.<system>.cursor-cli-json` provides an optional static `cli.json` for
Cursor. The shell does not install it or modify editor permissions.

## Update GitButler

Update `version`, `build` and the platform hashes in `nix/gitbutler.nix`.
Refresh `skill/SKILL.md` and `skill/references/` from the packaged CLI using
`but skill install --path <scratch-directory>`. Preserve the scoped publication
exceptions in rule 1 and the Maintaining This Skill appendix.

Run `nix flake check` to verify the skill version and reference files. After
publishing, update the workspace pin with `nix flake update but`.
