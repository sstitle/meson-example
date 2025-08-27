{
  description = "C++ Hello World project with Meson";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        # To import a flake module
        # 1. Add foo to inputs
        # 2. Add foo as a parameter to the outputs function
        # 3. Add here: foo.flakeModule

      ];
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ];
      perSystem = { config, self', inputs', pkgs, system, ... }: {
        # Per-system attributes can be defined here. The self' and inputs'
        # module parameters provide easy access to attributes of the same
        # system.

        # Development shell with Meson build tools
        devShells.default = pkgs.mkShell {
          name = "cpp-meson-dev-shell";

          buildInputs = with pkgs; [
            meson
            ninja
            gcc
            git
          ];

          shellHook = ''
            echo "C++ development environment with Meson ready!"
          '';
        };

        # Build the hello-world package
        packages.hello = import ./src { inherit pkgs; };
        packages.default = self'.packages.hello;
      };
      flake = {
        # The usual flake attributes can be defined here, including system-
        # agnostic ones like nixosModule and system-enumerating ones, although
        # those are more easily expressed in perSystem.

      };
    };
}
