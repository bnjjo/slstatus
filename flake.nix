{
  description = "slstatus";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in {
    packages.x86_64-linux.default = pkgs.stdenv.mkDerivation {
      pname = "slstatus";
      version = "1.1";
      src = ./.;
      buildInputs = with pkgs; [
        libx11
      ];
      installPhase = ''
        make PREFIX=$out install
      '';
    };
  };
}
