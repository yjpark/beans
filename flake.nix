{
  description = "Beans - agentic-first issue tracker";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            # Go
            go

            # Node.js & pnpm
            nodejs
            pnpm

            # Build/dev tools
            svu
            watchexec

            # Used by mise
            mise
          ];

          shellHook = ''
            echo "beans dev shell ready"
            echo "  go:        $(go version | cut -d' ' -f3)"
            echo "  node:      $(node --version)"
            echo "  pnpm:      $(pnpm --version)"
          '';
        };
      });
}
