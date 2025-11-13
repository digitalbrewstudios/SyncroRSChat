{ ... }:
{
  #imports = [ inputs.treefmt-nix.flakeModule ];
  perSystem =
    { ... }:
    {
      treefmt-nix = {
        programs = {
          # keep-sorted start block=yes newline_separated=no
          keep-sorted.enable = true;
          nixfmt-rfc-style.enable = true;
          taplo.enable = true;
          rustfmt.enable = true;
          cargo-check.enable = true;
          clippy.enable = true;
          clippy.settings.denyWarnings = true;
          statix = {
            enable = true;
            priority = -2;
          };
          # keep-sorted end
        };
      };
    };
}
