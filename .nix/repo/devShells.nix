{
  inputs,
  cell,
}: let
  devshell = import "${inputs.self}/lib" {
    pkgs = inputs.nixpkgs;
  };
in {
  default = devshell.mkShell {
    packages = [inputs.nixpkgs.alejandra];
    env."HELLO".value = "world!";
    enterShellCommands.test = {
      text = "echo Hello $HELLO";
      deps = ["env"];
    };
  };
}
