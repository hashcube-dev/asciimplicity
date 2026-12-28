{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    systems.url = "github:nix-systems/default-linux";
    iosevka-hashcube.url = "git+https://tangled.org/did:plc:efquyxtdunysezeo27wkrw5l";
    tinted-builder-rust.url = "github:hashcube-dev/tinted-builder-rust";
  };
  outputs =
    {
      self,
      nixpkgs,
      systems,
      iosevka-hashcube,
      tinted-builder-rust,
      ...
    }:
    let
      eachSystem = nixpkgs.lib.genAttrs (import systems);
    in
    {
      devShells = eachSystem (
        system:
        let
          pkgs = import nixpkgs { system = "${system}"; };
        in
        {
          default = pkgs.mkShellNoCC { packages = with pkgs; [
            nushell
            typst
            typstPackages.catppuccin
            iosevka-hashcube.packages.${system}.default
            tinted-builder-rust.packages.${system}.default
            catppuccin-catwalk
          ]; };
        }
      );
    };
}
