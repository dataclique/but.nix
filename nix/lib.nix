{ pkgs }:

let
  cursorPermissionAllow = [
    "Shell(but:status*)"
    "Shell(but:diff*)"
    "Shell(but:show*)"
    "Shell(but:branch list*)"
    "Shell(but:branch show*)"
    "Shell(but:pull --check*)"
    "Shell(but:resolve status*)"
    "Shell(but:skill check*)"
    "Shell(but:commit*)"
    "Shell(but:branch new*)"
    "Shell(but:branch delete*)"
    "Shell(but:apply*)"
    "Shell(but:unapply*)"
    "Shell(but:amend*)"
    "Shell(but:rub*)"
    "Shell(but:squash*)"
    "Shell(but:move*)"
    "Shell(but:reword*)"
    "Shell(but:absorb*)"
    "Shell(but:uncommit*)"
    "Shell(but:stage*)"
    "Shell(but:pick*)"
    "Shell(but:pull*)"
    "Shell(but:resolve*)"
    "Shell(but:clean*)"
    "Shell(but:setup*)"
    "Shell(but:undo*)"
    "Shell(but:redo*)"
    "Shell(but:oplog*)"
    "Shell(but:push*)"
    "Shell(but:pr*)"
  ];

  cursorCliJson = pkgs.writeTextFile {
    name = "but-cursor-cli";
    destination = "/cli.json";
    text = builtins.toJSON {
      permissions = {
        allow = cursorPermissionAllow;
        deny = [ ];
      };
    };
  };
in
{
  inherit cursorPermissionAllow cursorCliJson;

  gitbutler-cli = import ./gitbutler.nix {
    inherit pkgs;
    inherit (pkgs) lib;
  };

  skill = pkgs.runCommand "gitbutler-skill" { } ''
    mkdir -p "$out"
    cp ${../skill/SKILL.md} "$out/SKILL.md"
    cp -r ${../skill/references} "$out/references"
  '';
}
