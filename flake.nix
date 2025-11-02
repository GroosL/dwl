{
  description = "dwl dev shell with wlroots 0.19";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs = { nixpkgs, ... }: let
    system = "x86_64-linux";

    pkgs = import nixpkgs {
      inherit system;
      overlays = [
        (final: prev: {
          # we only override it for buildInputs etc. inside dwl’s devShell
          dwl = prev.dwl.override {
            wlroots = pkgs.wlroots_0_19;
          };
        })
      ];
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      # use the dependencies from dwl, but override wlroots
      inputsFrom = [ pkgs.dwl ];
      packages = [ pkgs.wlroots_0_19 pkgs.pixman pkgs.tllist pkgs.fcft pkgs.libdrm.dev ];
    };
  };
}
