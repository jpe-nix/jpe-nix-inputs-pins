{
  # Inputs-only flake: the single place nixpkgs, NixOS, Home Manager and
  # nix-darwin releases are named for the whole jpe-nix estate. The 26.11
  # nixpkgs channel is `nixpkgs-26.11`, without a Darwin-specific suffix.
  #
  # `nixos` is the NixOS channel of the pinned release, for NixOS-only consumers.
  # `home-manager-unstable` pairs Home Manager master with nixpkgs-unstable
  # for libraries that deliberately track unstable.
  #
  # Every jpe-nix flake, libraries and hosts alike, takes this flake as an
  # input on its floating major tag and follows it:
  #
  #   inputs.pins.url = "github:jpe-nix/jpe-nix-inputs-pins?ref=v<major>";
  #   inputs.nixpkgs.follows = "pins/nixpkgs";
  #   inputs.nixos.follows = "pins/nixos"; # for NixOS-only consumers
  #   inputs.home-manager.follows = "pins/home-manager";
  #   inputs.home-manager-unstable.follows = "pins/home-manager-unstable";
  #   inputs.nix-darwin.follows = "pins/nix-darwin";
  #
  # A top-level flake points each library at its own copy:
  #
  #   inputs.<lib>.inputs.pins.follows = "pins";
  #
  # Moving to a new release is one edit to the URLs below; every other repo
  # only relocks. Release literals anywhere else are rejected by the shared
  # pre-commit guard.
  description = "Nixpkgs, NixOS, Home Manager and nix-darwin pins for jpe-nix hosts";

  inputs = {
    # Release branch = the intended major pin. Moving to a new release is an
    # edit to these URLs, nothing else in the estate.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";

    nixos.url = "github:NixOS/nixpkgs/nixos-26.11";

    # For individual packages whose usable version outruns the stable release.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Followers reference the inputs above through `follows`, not outputs.
  outputs = _: { };
}
