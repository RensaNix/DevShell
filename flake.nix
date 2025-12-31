{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    ren.url = "gitlab:rensa-nix/core/v0.1.1?dir=lib";
  };

  outputs = {
    self,
    ren,
    ...
  } @ inputs:
    ren.buildWith
    {
      inherit inputs;
      cellsFrom = ./nix;
      transformInputs = system: i:
        i
        // {
          pkgs = import i.nixpkgs {inherit system;};
        };
      cellBlocks = with ren.blocks; [
        (simple "devShells")
        (simple "tests")
        (simple "benchmark")
        (simple "docs")
        (simple "ci")
        (simple "soonix")
      ];
    }
    {
      packages = ren.select self [
        ["repo" "tests"]
        ["repo" "benchmark"]
        ["repo" "docs"]
        ["repo" "ci" "packages"]
        ["repo" "soonix" "packages"]
      ];
    };
}
