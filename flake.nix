{
  description = "Noel's home configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nix-hardware.url = "github:nixos/nixos-hardware";

    nixgl = {
      url = "github:nix-community/nixGL?ref=main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fex.url = "sourcehut:~nilium/go-fex";
    sql.url = "sourcehut:~nilium/sql";

    helix.url = "github:helix-editor/helix?rev=63725a38fc4fc665acfac39301939af60c711bbc";
    jujutsu.url = "github:jj-vcs/jj/v0.39.0";
    zig.url = "github:mitchellh/zig-overlay";
    zls.url = "github:zigtools/zls/0.15.1";
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      ntk' = ./lib;
      ntk = import ntk' {
        inherit nixpkgs;
        systems = [
          "x86_64-linux"
          "aarch64-linux"
          "aarch64-darwin"
        ];
      };
    in
    (ntk.merge inputs [
      # Modules
      ./packages # Shared packages
      ./nixos # Most NixOS modules
      ./home # Most home-manager modules

      # Machines
      ./sirin # sirin, x86_64-linux
      ./dolya # dolya, aarch64-darwin
      ./veles # veles, x86_64-linux
      ./zosim

      # Common outputs
      ./dot-shell.nix # devShells
      ./formatter.nix # Formatter

      {
        outputs.lib = ntk;
      }
    ]);
}
