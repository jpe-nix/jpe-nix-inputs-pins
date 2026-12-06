# jpe-nix-inputs-pins

An inputs-only flake that pins `nixpkgs`, `nixpkgs-unstable`, `home-manager`,
`home-manager-unstable`, `nix-darwin` and `nixos` for the jpe-nix estate.
`home-manager-unstable` is Home Manager master, following `nixpkgs-unstable`,
for libraries that track unstable. The `nixos` input is the NixOS channel of the
pinned release, for NixOS-only consumers.

[![CI][ci-badge]][ci]

[ci-badge]: https://github.com/jpe-nix/jpe-nix-inputs-pins/actions/workflows/ci-gate.yml/badge.svg
[ci]: https://github.com/jpe-nix/jpe-nix-inputs-pins/actions/workflows/ci-gate.yml
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Installation

Every jpe-nix flake, including library flakes, adds the pins input with its
floating major tag:

```nix
inputs.pins.url = "github:jpe-nix/jpe-nix-inputs-pins?ref=v<major>";
```

## Usage

This flake has no outputs. Library flakes follow the inputs they use from pins:

```nix
{
  inputs = {
    pins.url = "github:jpe-nix/jpe-nix-inputs-pins?ref=v<major>";
    nixpkgs.follows = "pins/nixpkgs";
    nixos.follows = "pins/nixos"; # NixOS-only consumers
    nixpkgs-unstable.follows = "pins/nixpkgs-unstable";
    home-manager.follows = "pins/home-manager";
    home-manager-unstable.follows = "pins/home-manager-unstable";
    nix-darwin.follows = "pins/nix-darwin";
  };
}
```

Top-level flakes use pins themselves and point each library at that pins input:

```nix
{
  inputs = {
    pins.url = "github:jpe-nix/jpe-nix-inputs-pins?ref=v<major>";
    nixpkgs.follows = "pins/nixpkgs";
    some-library.url = "github:jpe-nix/some-library?ref=v<major>";
    some-library.inputs.pins.follows = "pins";
  };
}
```

After `nix flake update pins`, the lock file carries the exact revisions.

## Contract

- **Every jpe-nix flake consumes pins.** Libraries and host flakes add this flake as an input and follow the roots
  they use.
- **Top-level flakes pass their pins input to libraries.** Each library follows its own pins input, so the
  top-level flake can share the same release selection across its inputs.
- **Release literals live only in this flake.** A release change edits the URLs in `flake.nix`; every other
  repository only relocks.

## Contributing

Open a pull request. CI checks the flake and the lock.

## License

[MIT](LICENSE)

---

Docs: <https://docs.jacobpevans.com>
