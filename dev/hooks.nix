{ inputs, ... }:
{
  imports = [ inputs.git-hooks-nix.flakeModule ];
  perSystem =
    { config, ... }:
    {
      pre-commit = {
        check.enable = false;
        settings.hooks = {
          commitizen.enable = true;
          check-merge-conflicts.enable = true;
          no-commit-to-branch.enable = true;
          deadnix.enable = true;
          treefmt = {
            enable = true;
            package = config.formatter;
          };
        };
      };
    };
}
