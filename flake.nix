{
  description = ''
    TZSP implementation with RUST
  '';

  outputs =
    { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        tzsp-rs = pkgs.callPackage ./. { };
      in
      {
        packages = {
          inherit tzsp-rs;
          default = self.packages.${system}.tzsp-rs;
        };
        formatter = pkgs.nixfmt-rfc-style;
        devShells.default = pkgs.mkShell {
          inputsFrom = [ tzsp-rs ];
          packages = with pkgs; [
            rust-analyzer
            rustfmt
          ];
        };
      }
    );
}
