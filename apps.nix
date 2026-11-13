
{ pkgs, pkgsUnstable, herdrPkg, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "google-chrome"
    ];

  environment.systemPackages = [
    pkgs.google-chrome
    pkgs.gh
    pkgs.git
    pkgs.jq
    pkgs.python3

    pkgsUnstable.claude-code
    pkgsUnstable.codex

    herdrPkg
  ];

  programs.direnv.enable = true;
}
