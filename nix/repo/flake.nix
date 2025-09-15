{
  inputs = {
    nixtest-lib.url = "gitlab:TECHNOFAB/nixtest?dir=lib";
    nixmkdocs.url = "gitlab:TECHNOFAB/nixmkdocs?dir=lib";
    mkdocs-material-umami.url = "gitlab:technofab/mkdocs-material-umami";
  };
  outputs = i:
    i
    // {
      ntlib = i.nixtest-lib.lib {inherit (i.parent) pkgs;};
      doclib = i.nixmkdocs.lib {
        inherit (i.parent) pkgs;
        inherit (i.parent.pkgs) lib;
      };
      devshell = import "${i.parent.self}/lib" {inherit (i.parent) pkgs;};
    };
}
