{
  description = "Mango CLI and VPN client";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = {nixpkgs, ...}: let
    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    pkgsFor = system: nixpkgs.legacyPackages.${system};
  in {
    packages = forAllSystems (
      system: let
        pkgs = pkgsFor system;
      in rec {
        mango-cli = pkgs.buildGoModule (finalAttrs: {
          pname = "mango-cli";
          version = "0.24.3";
          src = ./.;

          vendorHash = "sha256-1nZCbrb5ZkujxTiBejvayEmFjBGT1NJBksHvjVtPQ8k=";

          ldflags = [
            "-s"
            "-w"
            "-X github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
          ];

          postInstall = ''
            mv "$out/bin/cli" "$out/bin/mango"
          '';

          meta = with pkgs.lib; {
            description = "Mango CLI and VPN client";
            homepage = "https://github.com/MagnoDaza/mango-cli";
            license = licenses.agpl3Only;
            maintainers = [];
            mainProgram = "mango";
          };
        });

        default = mango-cli;
      }
    );

    devShells = forAllSystems (
      system: let
        pkgs = pkgsFor system;

        inherit
          (pkgs)
          go
          golangci-lint
          ;
      in {
        default = pkgs.mkShell {
          buildInputs = [
            go
            golangci-lint
          ];
        };
      }
    );
  };
}
