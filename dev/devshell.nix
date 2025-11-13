{
  perSystem =
    {
      pkgs,
      config,
      system,
      ...
    }:
    {
      # _module.args.pkgs = import inputs.nixpkgs {
      #   inherit system;
      #   overlays = [
      #     (import inputs.rust-overlay)
      #   ];
      # };
      devShells.default = pkgs.mkShell {
        shellHook = config.pre-commit.installationScript;
        packages = with pkgs; [
          config.formatter
          rust-bin.stable.default
          dioxus-cli
          tailwindcss_4
        ];
      };
    };
}
