{
  description = "Development flake for syncroRSChat";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    #TODO: Once https://github.com/NixOS/flake-compat/pull/75 remove ?ref=
    flake-compat = "github:NixOS/flake-compat?ref=pull/75/merge";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    rust-overlay.url = "github:oxalica/rust-overlay";

    # keep-sorted start block=yes newline_separated=yes
    git-hooks-nix = {
      url = "github:cachix/git-hooks.nix";
      inputs.flake-compat.follows = "flake-compat";
    };

    # keep-sorted end
  };

  outputs = { ... }: { };
}
