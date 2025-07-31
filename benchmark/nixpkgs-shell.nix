let
  shared = import ./shared.nix;
in
  shared.pkgs.mkShell {}
