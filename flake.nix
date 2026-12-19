{
  description = "Dan's Den - Hugo blog (congo theme)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems =
        f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            # nixpkgs builds hugo with +extended, which congo's SCSS needs.
            pkgs.hugo
            # Hugo Modules shells out to go; `hugo mod get` fails without it.
            pkgs.go
          ];

          shellHook = ''
            echo "$(hugo version | cut -d' ' -f1-2)  |  $(go version | cut -d' ' -f1-3)"
          '';
        };
      });
    };
}
