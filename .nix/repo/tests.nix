{
  inputs,
  cell,
}: let
  pkgs = inputs.nixpkgs;
  ntlib = inputs.nixtest-lib.lib {inherit pkgs;};
  devshell = import "${inputs.self}/lib" {inherit pkgs;};
in {
  tests = ntlib.mkNixtest {
    modules = ntlib.autodiscover {dir = "${inputs.self}/tests";};
    args = {
      inherit ntlib devshell pkgs;
    };
  };
}
