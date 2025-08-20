{inputs, ...}: let
  inherit (inputs) pkgs ntlib devshell;
in {
  tests = ntlib.mkNixtest {
    modules = ntlib.autodiscover {dir = "${inputs.self}/tests";};
    args = {
      inherit ntlib devshell pkgs;
    };
  };
}
