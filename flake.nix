{
  outputs = inputs: import ./outputs.nix inputs;

  nixConfig = {
    allow-import-from-derivation = false;
    extra-substituters = [ "https://jan4843.cachix.org" ];
    extra-trusted-public-keys = [ "jan4843.cachix.org-1:TDZmiqhqD9XQxvntxxQe5C3S5aToFAYLlzdqkXZ4tyo=" ];
  };

  # https://nixos.org/manual/nixos/stable/release-notes
  # https://nixos.org/manual/nixpkgs/stable/release-notes
  # https://github.com/nix-darwin/nix-darwin/blob/master/CHANGELOG
  # https://nix-community.github.io/home-manager/release-notes.xhtml
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.11";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  inputs = {
    nixpkgs-25-05.url = "github:nixos/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    nixgl = {
      url = "github:nix-community/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    homebrew = {
      url = "github:homebrew/brew/7.0.24"; # UPDATE:github-latest
      flake = false;
    };
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };
  };
}
