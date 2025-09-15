{inputs, ...}: let
  inherit (inputs) pkgs devshell treefmt;
in {
  default = devshell.mkShell {
    packages = [
      pkgs.nil
      (treefmt.mkWrapper pkgs {
        programs = {
          alejandra.enable = true;
          statix.enable = true;
          deadnix.enable = true;
          mdformat.enable = true;
        };
      })
    ];
    meta = {
      enableMenu = true;
      showMenu = "always";
      entries = {
        "World" = {
          section = "Hello";
          description = "meow";
        };
      };
    };
  };
}
