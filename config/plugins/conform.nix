{
  plugins.conform-nvim = {
    enable = true;
    autoInstall = {
      enable = true;
      # pint comes from the project's composer deps, not nixpkgs.
      overrides.pint = null;
    };

    settings = {
      # LSP formats filetypes with no formatter listed (rust, lua, ...), like lsp-format did.
      default_format_opts.lsp_format = "fallback";
      format_on_save.timeout_ms = 1000;

      formatters_by_ft =
        let
          prettier = [ "prettierd" ];
        in
        {
          blade = [ "blade-formatter" ];
          c = [ "clang_format" ];
          cpp = [ "clang_format" ];
          nix = [ "nixfmt" ];
          php = [ "pint" ];
          javascript = prettier;
          javascriptreact = prettier;
          typescript = prettier;
          typescriptreact = prettier;
          vue = prettier;
          css = prettier;
          scss = prettier;
          less = prettier;
          html = prettier;
          json = prettier;
          jsonc = prettier;
          yaml = prettier;
          markdown = prettier;
          graphql = prettier;
        };
    };
  };
}
