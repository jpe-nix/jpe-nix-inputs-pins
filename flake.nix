{
  # Inputs-only flake: the single place a nixpkgs, home-manager or nix-darwin
  # release is named for the whole jpe-nix estate.
  #
  # Every jpe-nix flake, libraries and hosts alike, takes this flake as an
  # input on its floating major tag and follows it:
  #
  #   inputs.pins.url = "github:jpe-nix/jpe-nix-inputs-pins?ref=v<major>";
  #   inputs.nixpkgs.follows = "pins/nixpkgs";
  #   inputs.home-manager.follows = "pins/home-manager";
  #   inputs.nix-darwin.follows = "pins/nix-darwin";
  #
  # A top-level flake points each library at its own copy:
  #
  #   inputs.<lib>.inputs.pins.follows = "pins";
  #
  # Moving to a new release is one edit to the URLs below; every other repo
  # only relocks. Release literals anywhere else are rejected by the shared
  # pre-commit guard.
  description = "Nixpkgs, home-manager and nix-darwin pins for jpe-nix hosts";

  inputs = {
    # Release branch = the intended major pin. Moving to a new release is an
    # edit to these URLs, nothing else in the estate.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    # For individual packages whose usable version outruns the stable release.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Followers reference the inputs above through `follows`, not outputs.
  outputs = _: { };
}
